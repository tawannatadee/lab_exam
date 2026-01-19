import 'package:flutter/material.dart';
import '../models/homework.dart';

// AI-ASSISTED: Task form screen for adding new homework
class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final _formKey = GlobalKey<FormState>();
  final _subjectController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _scoreController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // AI-ASSISTED: BONUS 1 - Initialize animation controller for save button
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _subjectController.dispose();
    _descriptionController.dispose();
    _scoreController.dispose();
    super.dispose();
  }

  // AI-ASSISTED: Validate and save homework
  void _saveHomework() {
    if (_formKey.currentState!.validate()) {
      // AI-ASSISTED: BONUS 1 - Trigger animation on save
      _animationController.forward().then((_) {
        _animationController.reverse();
      });

      final homework = Homework(
        id: DateTime.now().toString(),
        subject: _subjectController.text,
        title: _descriptionController.text,
        maxScore: double.parse(_scoreController.text),
      );

      Navigator.of(context).pop(homework);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มงานใหม่')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // AI-ASSISTED: Subject field - Validation: not empty
              TextFormField(
                controller: _subjectController,
                decoration: InputDecoration(
                  labelText: 'ชื่อวิชา *',
                  hintText: 'เช่น แคลคูลัส, ฟิสิกส์',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาระบุชื่อวิชา';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // AI-ASSISTED: Description field - Validation: min 5 characters
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: 'รายละเอียดงาน *',
                  hintText: 'เช่น ส่งรายงาน, ทำแบบฝึกหัด',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                minLines: 3,
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาระบุรายละเอียด';
                  }
                  if (value.length < 5) {
                    return 'รายละเอียดต้องยาวกว่า 5 ตัวอักษร';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // AI-ASSISTED: Score field - Validation: number & > 0
              TextFormField(
                controller: _scoreController,
                decoration: InputDecoration(
                  labelText: 'คะแนนเต็ม *',
                  hintText: 'เช่น 10, 20, 50',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาระบุคะแนนเต็ม';
                  }
                  final score = double.tryParse(value);
                  if (score == null) {
                    return 'คะแนนต้องเป็นตัวเลข';
                  }
                  if (score <= 0) {
                    return 'คะแนนต้องมากกว่า 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              // AI-ASSISTED: BONUS 1 - Save button with scale animation
              ScaleTransition(
                scale: Tween<double>(
                  begin: 1.0,
                  end: 0.95,
                ).animate(_animationController),
                child: ElevatedButton(
                  onPressed: _saveHomework,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'บันทึกงาน',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
