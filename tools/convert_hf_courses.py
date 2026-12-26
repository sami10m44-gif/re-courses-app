#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""تحويل مجموعة بيانات دورات Coursera من HuggingFace إلى صيغة تطبيق «مسارات الهندسة العكسية».

المصدر:
    https://huggingface.co/datasets/azrai99/coursera-course-dataset
    الرخصة: Apache-2.0
    الملف: coursera_course_2024.csv (6,645 صفًا)

الاستخدام:
    python3 tools/convert_hf_courses.py --limit 500 --sort enrolled
    python3 tools/convert_hf_courses.py --csv coursera_course_2024.csv --limit 0
    python3 tools/convert_hf_courses.py --min-rating 4.5 --min-reviews 100

المخرجات:
    ملف JSON بالشكل {"meta": {...}, "courses": [...]} وكل عنصر في courses يطابق
    نموذج Course في التطبيق:
        id, title, provider, instructor, level, workload, priceLabel,
        summary, learns, highlights
    مع حقل إضافي url لرابط الدورة في Coursera (اختياري للاستخدام لاحقًا).

ملاحظات مهمة:
    * لا يوجد عمود سعر في المصدر، لذلك priceLabel = "غير محدد" ولا نخترع أسعارًا.
    * الوصف والمهارات تبقى بالإنجليزية كما في المصدر.
    * لا تُضاف أي بيانات من خارج ملف المصدر؛ الحقول المشتقة (المستوى، المدة،
      النقاط البارزة) مجرد تحويل أو تجميع لحقول موجودة فيه.
"""

from __future__ import annotations

import argparse
import ast
import csv
import hashlib
import json
import re
import sys
import time
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

DATASET_ID = "azrai99/coursera-course-dataset"
DATASET_URL = f"https://huggingface.co/datasets/{DATASET_ID}"
DEFAULT_FILE = "coursera_course_2024.csv"
LICENSE = "Apache-2.0"

LEVEL_MAP = {
    "beginner level": "مبتدئ",
    "intermediate level": "متوسط",
    "advanced level": "متقدم",
    "mixed level": "مختلط",
}


# --------------------------------------------------------------------------- #
# تنظيف وتحويل الحقول
# --------------------------------------------------------------------------- #

def clean(value: object) -> str:
    """يرجع النص بدون فراغات زائدة، ويعامل None / None النصية كفراغ."""
    if value is None:
        return ""
    text = str(value).replace("\u00a0", " ").strip()
    if text.lower() in {"none", "nan", "null"}:
        return ""
    return re.sub(r"\s+", " ", text)


def parse_int(value: object) -> int | None:
    text = clean(value).replace(",", "")
    if not text:
        return None
    try:
        return int(float(text))
    except ValueError:
        return None


def parse_float(value: object) -> float | None:
    text = clean(value).replace(",", "")
    if not text:
        return None
    try:
        number = float(text)
    except ValueError:
        return None
    return number if number > 0 else None


def _count_ar(n: int, one: str, two: str, few: str, many: str) -> str:
    if n == 1:
        return one
    if n == 2:
        return two
    if 3 <= n <= 10:
        return f"{n} {few}"
    return f"{n} {many}"


def hours_ar(hours: float) -> str:
    if hours == int(hours):
        n = int(hours)
        if n == 1:
            return "ساعة واحدة"
        if n == 2:
            return "ساعتان"
        if 3 <= n <= 10:
            return f"{n} ساعات"
        return f"{n} ساعة"
    return f"{hours:g} ساعة"


def weeks_ar(weeks: int) -> str:
    return _count_ar(weeks, "أسبوع", "أسبوعان", "أسابيع", "أسبوعًا")


def months_ar(months: int) -> str:
    return _count_ar(months, "شهر", "شهران", "أشهر", "شهرًا")


def arabic_workload(value: object) -> str:
    """يحوّل جدول Coursera الإنجليزي إلى نص عربي مبسّط، وإلا يبقي الأصل."""
    text = clean(value)
    if not text:
        return "غير متوفر"
    normalized = text.replace("–", "-").replace("—", "-")

    match = re.fullmatch(r"(\d+(?:\.\d+)?)\s*hours?\s+to\s+complete", normalized, re.I)
    if match:
        return hours_ar(float(match.group(1)))

    match = re.fullmatch(
        r"(\d+(?:\.\d+)?)\s*hours?\s+to\s+complete\s*"
        r"\((\d+)\s*weeks?\s+at\s+(\d+(?:\.\d+)?)\s*hours?\s+a\s+week\)",
        normalized,
        re.I,
    )
    if match:
        return (
            f"{hours_ar(float(match.group(1)))} "
            f"({weeks_ar(int(match.group(2)))}، {hours_ar(float(match.group(3)))} أسبوعيًا)"
        )

    match = re.fullmatch(
        r"(\d+)\s*weeks?\s+at\s+(\d+(?:\.\d+)?)\s*hours?\s+a\s+week",
        normalized,
        re.I,
    )
    if match:
        return f"{weeks_ar(int(match.group(1)))} ({hours_ar(float(match.group(2)))} أسبوعيًا)"

    match = re.fullmatch(
        r"(\d+)\s*months?(?:\s*\(at\s+(\d+(?:\.\d+)?)\s*hours?\s+a\s+week\)"
        r"|\s+at\s+(\d+(?:\.\d+)?)\s*hours?\s+a\s+week)?",
        normalized,
        re.I,
    )
    if match:
        months = months_ar(int(match.group(1)))
        hours = match.group(2) or match.group(3)
        if hours:
            return f"{months} (بحوالي {hours_ar(float(hours))} أسبوعيًا)"
        return months

    return text


def parse_skills(value: object, max_items: int) -> list[str]:
    """يقرأ عمود Skills (قائمة بايثون كنص) ويرجع مهارات فريدة."""
    text = clean(value)
    if not text:
        return []
    try:
        raw = ast.literal_eval(text)
    except (ValueError, SyntaxError):
        raw = [part.strip() for part in text.strip("[]").split(",")]
    if not isinstance(raw, (list, tuple)):
        return []

    seen: set[str] = set()
    skills: list[str] = []
    for item in raw:
        if not isinstance(item, str):
            continue
        skill = clean(item)
        if not skill or len(skill) > 80:
            continue
        key = skill.casefold()
        if key in seen:
            continue
        seen.add(key)
        skills.append(skill)
        if len(skills) >= max_items:
            break
    return skills


def make_summary(description: object, max_chars: int) -> str:
    text = clean(description)
    if not text:
        return "غير متوفر"
    if len(text) <= max_chars:
        return text
    cut = text[:max_chars]
    if " " in cut:
        cut = cut.rsplit(" ", 1)[0]
    return cut.rstrip(" ،.,;:") + "…"


def make_highlights(rating: float | None, reviews: int | None, enrolled: int | None) -> list[str]:
    highlights: list[str] = []
    if rating is not None:
        highlights.append(f"التقييم {rating:g} من 5")
    if reviews:
        highlights.append(f"{reviews:,} مراجعة")
    if enrolled:
        highlights.append(f"{enrolled:,} متدربًا")
    return highlights[:4]


def course_id(url: str, title: str) -> str:
    digest = hashlib.sha1((url or title).encode("utf-8")).hexdigest()[:10]
    return f"coursera-{digest}"


# --------------------------------------------------------------------------- #
# التنزيل والقراءة
# --------------------------------------------------------------------------- #

def download_csv(dataset_id: str, filename: str, destination: Path) -> Path:
    destination.parent.mkdir(parents=True, exist_ok=True)
    url = f"https://huggingface.co/datasets/{dataset_id}/resolve/main/{filename}"
    last_error: Exception | None = None
    for attempt in range(1, 4):
        try:
            print(f"تنزيل {filename} (محاولة {attempt}/3)...", flush=True)
            request = urllib.request.Request(url, headers={"User-Agent": "re-courses-converter/1.0"})
            with urllib.request.urlopen(request, timeout=180) as response, destination.open("wb") as handle:
                while True:
                    chunk = response.read(1024 * 1024)
                    if not chunk:
                        break
                    handle.write(chunk)
            return destination
        except Exception as error:  # noqa: BLE001 - نعيد المحاولة على أي خطأ شبكة
            last_error = error
            time.sleep(2 * attempt)
    raise SystemExit(f"فشل تنزيل الملف: {last_error}")


def load_rows(csv_path: Path):
    with csv_path.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        required = {"title", "Organization", "Instructor", "Level", "Schedule", "Description", "URL"}
        missing = required - set(reader.fieldnames or [])
        if missing:
            raise SystemExit(f"أعمدة مفقودة في الملف: {', '.join(sorted(missing))}")
        for row in reader:
            yield row


def to_course(row: dict, args: argparse.Namespace) -> dict | None:
    title = clean(row.get("title"))
    if not title:
        return None

    url = clean(row.get("URL"))
    rating = parse_float(row.get("rating"))
    reviews = parse_int(row.get("num_reviews"))
    enrolled = parse_int(row.get("enrolled"))
    raw_level = clean(row.get("Level")).casefold()
    provider = clean(row.get("Organization"))
    instructor = clean(row.get("Instructor"))

    return {
        "id": course_id(url, title),
        "title": title,
        "provider": provider or "غير متوفر",
        "instructor": instructor or "غير متوفر",
        "level": LEVEL_MAP.get(raw_level, "غير محدد"),
        "workload": arabic_workload(row.get("Schedule")),
        "priceLabel": "غير محدد",
        "summary": make_summary(row.get("Description"), args.summary_chars),
        "learns": parse_skills(row.get("Skills"), args.max_learns),
        "highlights": make_highlights(rating, reviews, enrolled),
        "url": url,
    }


def sort_key(name: str):
    if name == "enrolled":
        return lambda row: (row["_enrolled"] is not None, row["_enrolled"] or -1)
    if name == "rating":
        return lambda row: (
            row["_rating"] is not None,
            row["_rating"] or -1,
            row["_reviews"] or -1,
        )
    if name == "reviews":
        return lambda row: (row["_reviews"] is not None, row["_reviews"] or -1)
    return None


# --------------------------------------------------------------------------- #
# البرنامج الرئيسي
# --------------------------------------------------------------------------- #

def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="تحويل coursera-course-dataset من HuggingFace إلى courses.json",
    )
    parser.add_argument("--dataset", default=DATASET_ID)
    parser.add_argument("--csv", type=Path, default=None, help="ملف CSV محلي بدل التنزيل")
    parser.add_argument(
        "--out",
        type=Path,
        default=Path("assets/data/courses.json"),
        help="مسار ملف JSON الناتج",
    )
    parser.add_argument("--limit", type=int, default=500, help="عدد الدورات (0 = الكل)")
    parser.add_argument(
        "--sort",
        choices=["enrolled", "rating", "reviews", "none"],
        default="enrolled",
    )
    parser.add_argument("--min-rating", type=float, default=None)
    parser.add_argument("--min-reviews", type=int, default=None)
    parser.add_argument("--summary-chars", type=int, default=420)
    parser.add_argument("--max-learns", type=int, default=8)
    parser.add_argument("--cache-dir", type=Path, default=Path(".cache/hf"))
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)

    csv_path = args.csv
    if csv_path is None:
        csv_path = args.cache_dir / DEFAULT_FILE
        if not csv_path.exists() or csv_path.stat().st_size == 0:
            download_csv(args.dataset, DEFAULT_FILE, csv_path)

    rows_read = 0
    skipped_title = 0
    duplicates = 0
    neutralized: list[dict] = []
    seen_keys: set[str] = set()

    for row in load_rows(csv_path):
        rows_read += 1
        course = to_course(row, args)
        if course is None:
            skipped_title += 1
            continue

        rating = parse_float(row.get("rating"))
        reviews = parse_int(row.get("num_reviews"))
        enrolled = parse_int(row.get("enrolled"))
        if args.min_rating is not None and (rating is None or rating < args.min_rating):
            continue
        if args.min_reviews is not None and (reviews is None or reviews < args.min_reviews):
            continue

        dedupe_key = course["url"].casefold() if course["url"] else course["title"].casefold()
        if dedupe_key in seen_keys:
            duplicates += 1
            continue
        seen_keys.add(dedupe_key)

        course["_rating"] = rating
        course["_reviews"] = reviews
        course["_enrolled"] = enrolled
        neutralized.append(course)

    key = sort_key(args.sort)
    if key is not None:
        neutralized.sort(key=key, reverse=True)

    if args.limit > 0:
        neutralized = neutralized[: args.limit]

    for course in neutralized:
        del course["_rating"]
        del course["_reviews"]
        del course["_enrolled"]

    output = {
        "meta": {
            "source": f"https://huggingface.co/datasets/{args.dataset}",
            "license": LICENSE,
            "file": DEFAULT_FILE,
            "generated_at": datetime.now(timezone.utc).isoformat(timespec="seconds"),
            "rows_read": rows_read,
            "selected": len(neutralized),
            "skipped_missing_title": skipped_title,
            "duplicates_skipped": duplicates,
            "sort": args.sort,
            "limit": args.limit,
            "min_rating": args.min_rating,
            "min_reviews": args.min_reviews,
            "notes": [
                "priceLabel = غير محدد لأن الملف المصدر لا يحتوي عمود سعر.",
                "الوصف والمهارات بالإنجليزية كما في المصدر.",
                "workload وlevel تحويل عربي لحقول Schedule وLevel.",
            ],
        },
        "courses": neutralized,
    }

    args.out.parent.mkdir(parents=True, exist_ok=True)
    with args.out.open("w", encoding="utf-8") as handle:
        json.dump(output, handle, ensure_ascii=False, indent=2)
        handle.write("\n")

    print(f"قرأت {rows_read} صفًا، اخترت {len(neutralized)} دورة، تخطيت {skipped_title} بلا عنوان، وأزلت {duplicates} مكررًا.")
    print(f"الحفظ في: {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
