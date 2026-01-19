import 'package:flutter/material.dart';
import '../models/homework.dart';
import '../services/homework_service.dart';
import 'task_form_screen.dart';
import 'edit_task_screen.dart';
import 'statistics_screen.dart';

// AI-ASSISTED: Home page widget that manages homework list state
class HomeScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;
  final HomeworkService service;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
    required this.service,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    widget.service.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UniTask Planner'),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => StatisticsScreen(
                    homeworkList: widget.service.getAllHomework(),
                  ),
                ),
              );
            },
            tooltip: 'สถิติ',
          ),
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: widget.onThemeChanged,
            tooltip: Theme.of(context).brightness == Brightness.dark
                ? 'Light Mode'
                : 'Dark Mode',
          ),
        ],
      ),
      body: StatefulBuilder(
        builder: (context, setState) {
          return Column(
            children: [
              // AI-ASSISTED: Search bar (BONUS 4)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  onChanged: (query) {
                    setState(() {
                      widget.service.filterSearchResults(query);
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'ค้นหาวิชา...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              // AI-ASSISTED: List with Dismissible (BONUS 3) + Reorderable
              Expanded(
                child: widget.service.isEmpty()
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.checklist,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              widget.service.getSearchQuery().isEmpty
                                  ? 'ไม่มีงานที่ต้องทำ'
                                  : 'ไม่พบผลการค้นหา',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ReorderableListView(
                        onReorder: (oldIndex, newIndex) {
                          setState(() {
                            widget.service.reorderHomework(oldIndex, newIndex);
                          });
                        },
                        children: widget.service
                            .getFilteredList()
                            .map(
                              (homework) => _buildDismissibleItem(
                                homework,
                                context,
                                setState,
                              ),
                            )
                            .toList(),
                      ),
              ),
            ],
          );
        },
      ),
      // AI-ASSISTED: FAB with animation (BONUS 1)
      floatingActionButton: ScaleTransition(
        scale: AlwaysStoppedAnimation(1.0),
        child: FloatingActionButton(
          onPressed: () async {
            final newHomework = await Navigator.of(context).push<Homework>(
              MaterialPageRoute(builder: (context) => const TaskFormScreen()),
            );
            if (newHomework != null) {
              setState(() {
                widget.service.addHomework(newHomework);
              });
            }
          },
          tooltip: 'เพิ่มงาน',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  // AI-ASSISTED: Build dismissible with right=delete, left=edit (BONUS 3)
  Widget _buildDismissibleItem(
    Homework homework,
    BuildContext context,
    StateSetter setState,
  ) {
    return Dismissible(
      key: Key(homework.id),
      direction: DismissDirection.horizontal,
      // AI-ASSISTED: Left swipe (RTL) background - Delete
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      // AI-ASSISTED: Right swipe (LTR) background - Edit
      secondaryBackground: Container(
        color: Colors.blue,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          // Swipe right = Delete
          if (!context.mounted) return false;
          final confirm = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('ลบงาน?'),
              content: Text('คุณต้องการลบ "${homework.subject}" ใช่หรือไม่?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('ยกเลิก'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('ลบ'),
                ),
              ],
            ),
          );
          if (confirm ?? false) {
            widget.service.deleteHomework(homework.id);
            setState(() {});
            if (!context.mounted) return false;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('ลบงานแล้ว'),
                duration: Duration(seconds: 1),
              ),
            );
            return true; // Dismiss after delete
          }
          return false; // Don't dismiss if cancelled
        } else {
          // Swipe left = Edit
          if (!context.mounted) return false;
          final edited = await Navigator.of(context).push<Homework>(
            MaterialPageRoute(
              builder: (context) => EditTaskScreen(homework: homework),
            ),
          );
          if (edited != null) {
            setState(() {});
          }
          return false; // Don't dismiss after edit
        }
      },
      child: Card(
        key: ValueKey(homework.id),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          leading: Checkbox(
            value: homework.isDone,
            onChanged: (_) {
              setState(() {
                widget.service.toggleHomeworkDone(homework.id);
              });
            },
          ),
          title: Text(
            homework.subject,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              decoration: homework.isDone
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
          subtitle: Text(
            homework.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              decoration: homework.isDone
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${homework.maxScore} คะแนน',
                style: const TextStyle(fontSize: 12),
              ),
              if (homework.isDone)
                const Text(
                  '✓ เสร็จแล้ว',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
