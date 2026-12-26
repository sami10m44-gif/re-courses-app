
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
  });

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

  bool get isFree => priceLabel.startsWith('مجاني');
  bool get isPaid => !isFree;
}