import '../models/homework.dart';

// AI-ASSISTED: Service for statistics and advanced features
class StatisticsService {
  // AI-ASSISTED: Calculate total homework count
  static int getTotalHomework(List<Homework> list) => list.length;

  // AI-ASSISTED: Calculate completed homework count
  static int getCompletedHomework(List<Homework> list) =>
      list.where((hw) => hw.isDone).length;

  // AI-ASSISTED: Calculate completion percentage
  static double getCompletionPercentage(List<Homework> list) {
    if (list.isEmpty) return 0;
    return (getCompletedHomework(list) / getTotalHomework(list)) * 100;
  }

  // AI-ASSISTED: Calculate total score
  static double getTotalScore(List<Homework> list) =>
      list.fold(0, (sum, hw) => sum + hw.maxScore);

  // AI-ASSISTED: Calculate score of completed homework
  static double getCompletedScore(List<Homework> list) =>
      list.where((hw) => hw.isDone).fold(0, (sum, hw) => sum + hw.maxScore);

  // AI-ASSISTED: Get subject statistics
  static Map<String, int> getSubjectStatistics(List<Homework> list) {
    final stats = <String, int>{};
    for (var hw in list) {
      stats[hw.subject] = (stats[hw.subject] ?? 0) + 1;
    }
    return stats;
  }

  // AI-ASSISTED: Get pending homework count
  static int getPendingHomework(List<Homework> list) =>
      list.where((hw) => !hw.isDone).length;

  // AI-ASSISTED: Get average score per homework
  static double getAverageScore(List<Homework> list) {
    if (list.isEmpty) return 0;
    return getTotalScore(list) / getTotalHomework(list);
  }

  // AI-ASSISTED: Get top 3 most frequent subjects
  static List<String> getTopSubjects(List<Homework> list) {
    final stats = getSubjectStatistics(list);
    final sorted = stats.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(3).map((e) => e.key).toList();
  }
}
