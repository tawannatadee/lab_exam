import 'package:flutter/material.dart';
import '../models/homework.dart';

// AI-ASSISTED: Screen for editing existing homework tasks
class EditTaskScreen extends StatefulWidget {
  final Homework homework;

  const EditTaskScreen({super.key, required this.homework});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen>
    with TickerProviderStateMixin {
  late TextEditingController _subjectController;
  late TextEditingController _descriptionController;
  late TextEditingController _scoreController;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // AI-ASSISTED: Initialize controllers with existing values
    _subjectController = TextEditingController(text: widget.homework.subject);
    _descriptionController = TextEditingController(text: widget.homework.title);
    _scoreController = TextEditingController(
      text: widget.homework.maxScore.toString(),
    );

    // AI-ASSISTED: Setup animation
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    _scoreController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    if (_formKey.currentState!.validate()) {
      // AI-ASSISTED: Update homework object
      widget.homework.subject = _subjectController.text;
      widget.homework.title = _descriptionController.text;
      widget.homework.maxScore = double.parse(_scoreController.text);

      Navigator.of(context).pop(widget.homework);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('แก้ไขงาน'), elevation: 2),
      body: ScaleTransition(
        scale: _scaleAnimation,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  // AI-ASSISTED: Subject field
                  TextFormField(
                    controller: _subjectController,
                    decoration: InputDecoration(
                      labelText: 'ชื่อวิชา',
                      prefixIcon: const Icon(Icons.subject),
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
                  // AI-ASSISTED: Description field with validation (min 5 chars)
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'รายละเอียดงาน',
                      prefixIcon: const Icon(Icons.description),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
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
                  // AI-ASSISTED: Score field
                  TextFormField(
                    controller: _scoreController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'คะแนนเต็ม',
                      prefixIcon: const Icon(Icons.score),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'กรุณาระบุคะแนน';
                      }
                      final score = double.tryParse(value);
                      if (score == null || score <= 0) {
                        return 'คะแนนต้องเป็นตัวเลขและมากกว่า 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),
                  // AI-ASSISTED: Save button
                  ElevatedButton.icon(
                    onPressed: _saveChanges,
                    icon: const Icon(Icons.save),
                    label: const Text('บันทึกการเปลี่ยนแปลง'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // AI-ASSISTED: Cancel button
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.cancel),
                    label: const Text('ยกเลิก'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
