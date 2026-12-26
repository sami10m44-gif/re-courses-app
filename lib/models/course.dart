class Course {
  const Course({
    required this.id,
    required this.title,
    required this.provider,
    required this.instructor,
    required this.level,
    required this.workload,
    required this.priceLabel,
    required this.summary,
    required this.learns,
    required this.highlights,
    this.url,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    String text(Object? value, [String fallback = '']) {
      if (value == null) return fallback;
      final cleaned = value.toString().trim();
      return cleaned.isEmpty ? fallback : cleaned;
    }

    List<String> strings(Object? value) {
      if (value is! List) return const [];
      return value
          .whereType<String>()
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toList(growable: false);
    }

    return Course(
      id: text(json['id']),
      title: text(json['title'], 'بدون عنوان'),
      provider: text(json['provider'], 'غير متوفر'),
      instructor: text(json['instructor'], 'غير متوفر'),
      level: text(json['level'], 'غير محدد'),
      workload: text(json['workload'], 'غير متوفر'),
      priceLabel: text(json['priceLabel'], 'غير محدد'),
      summary: text(json['summary'], 'غير متوفر'),
      learns: strings(json['learns']),
      highlights: strings(json['highlights']),
      url: text(json['url']).isEmpty ? null : text(json['url']),
    );
  }

  final String id;
  final String title;
  final String provider;
  final String instructor;
  final String level;
  final String workload;
  final String priceLabel;
  final String summary;
  final List<String> learns;
  final List<String> highlights;

  /// رابط الدورة الأصلي إن وُجد (دورات HuggingFace تأتي مع رابط Coursera).
  final String? url;

  bool get isFree => priceLabel.startsWith('مجاني');
  bool get isPaid => priceLabel.startsWith('مدفوع');

  /// دورات المصادر التي لا تذكر السعر (مثل مجموعة Coursera) لا تُحسب مجانية ولا مدفوعة.
  bool get hasKnownPrice => isFree || isPaid;
}
