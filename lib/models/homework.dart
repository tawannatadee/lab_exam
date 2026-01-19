// AI-ASSISTED: Data model representing a homework task
class Homework {
  final String id;
  String subject;
  String title;
  double maxScore;
  bool isDone;

  Homework({
    required this.id,
    required this.subject,
    required this.title,
    required this.maxScore,
    this.isDone = false,
  });
}
