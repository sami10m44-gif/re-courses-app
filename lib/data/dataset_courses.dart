import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/course.dart';

/// مسار ملف الدورات المولّد من مجموعة HuggingFace (انظر tools/convert_hf_courses.py).
const String kDatasetAsset = 'assets/data/courses.json';

/// يقرأ الدورات الإضافية من ملف JSON المضمّن في التطبيق.
Future<List<Course>> loadDatasetCourses() async {
  final raw = await rootBundle.loadString(kDatasetAsset);
  final decoded = jsonDecode(raw);
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('صيغة ملف الدورات غير متوقعة');
  }
  final list = decoded['courses'];
  if (list is! List) {
    throw const FormatException('لا يوجد مفتاح courses في ملف الدورات');
  }
  return list
      .whereType<Map<String, dynamic>>()
      .map(Course.fromJson)
      .toList(growable: false);
}
