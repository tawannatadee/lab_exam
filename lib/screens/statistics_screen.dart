import 'package:flutter/material.dart';
import '../models/homework.dart';
import '../services/statistics_service.dart';

// AI-ASSISTED: Statistics screen showing homework analytics
class StatisticsScreen extends StatelessWidget {
  final List<Homework> homeworkList;

  const StatisticsScreen({super.key, required this.homeworkList});

  @override
  Widget build(BuildContext context) {
    final total = StatisticsService.getTotalHomework(homeworkList);
    final completed = StatisticsService.getCompletedHomework(homeworkList);
    final percentage = StatisticsService.getCompletionPercentage(homeworkList);
    final totalScore = StatisticsService.getTotalScore(homeworkList);
    final completedScore = StatisticsService.getCompletedScore(homeworkList);
    final pending = StatisticsService.getPendingHomework(homeworkList);
    final avgScore = StatisticsService.getAverageScore(homeworkList);
    final topSubjects = StatisticsService.getTopSubjects(homeworkList);

    return Scaffold(
      appBar: AppBar(title: const Text('สถิติงาน'), elevation: 2),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AI-ASSISTED: Overall progress card
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ความคืบหน้าโดยรวม',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: percentage / 100,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${percentage.toStringAsFixed(1)}% ($completed/$total)',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // AI-ASSISTED: Statistics grid
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStatCard(
                  'งานทั้งหมด',
                  total.toString(),
                  Colors.blue,
                  Icons.assignment,
                ),
                _buildStatCard(
                  'เสร็จแล้ว',
                  completed.toString(),
                  Colors.green,
                  Icons.check_circle,
                ),
                _buildStatCard(
                  'ยังไม่เสร็จ',
                  pending.toString(),
                  Colors.orange,
                  Icons.pending_actions,
                ),
                _buildStatCard(
                  'คะแนนเฉลี่ย',
                  avgScore.toStringAsFixed(1),
                  Colors.purple,
                  Icons.grade,
                ),
              ],
            ),
            const SizedBox(height: 24),
            // AI-ASSISTED: Score breakdown
            const Text(
              'คะแนนรวม',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildScoreRow(
                      'คะแนนทั้งหมด',
                      '${totalScore.toStringAsFixed(1)} คะแนน',
                    ),
                    const Divider(),
                    _buildScoreRow(
                      'คะแนนที่ได้',
                      '${completedScore.toStringAsFixed(1)} คะแนน',
                      color: Colors.green,
                    ),
                    const Divider(),
                    _buildScoreRow(
                      'คะแนนที่เหลือ',
                      '${(totalScore - completedScore).toStringAsFixed(1)} คะแนน',
                      color: Colors.orange,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // AI-ASSISTED: Top subjects
            if (topSubjects.isNotEmpty) ...[
              const Text(
                'วิชาที่มีงานมากที่สุด',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: topSubjects.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final subject = topSubjects[index];
                    final count = StatisticsService.getSubjectStatistics(
                      homeworkList,
                    )[subject]!;
                    return ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(subject),
                      trailing: Text(
                        '$count งาน',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
              ),
            ],
            if (total == 0) ...[
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    Icon(Icons.bar_chart, size: 64, color: Colors.grey[400]),
                    const SizedBox(height: 16),
                    Text(
                      'ยังไม่มีข้อมูลสถิติ',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // AI-ASSISTED: Helper method to build stat cards
  Widget _buildStatCard(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withValues(alpha: 0.1),
              color.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // AI-ASSISTED: Helper method to build score rows
  Widget _buildScoreRow(
    String label,
    String value, {
    Color color = Colors.black87,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}
