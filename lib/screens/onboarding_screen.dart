import 'package:flutter/material.dart';

// AI-ASSISTED: BONUS 5 - Onboarding screen with PageView
class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // AI-ASSISTED: BONUS 5 - Build onboarding page content
  Widget buildOnboardingPage({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 100, color: Colors.deepPurple),
        const SizedBox(height: 32),
        Text(
          title,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            description,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            // AI-ASSISTED: BONUS 5 - PageView with 3 onboarding pages
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                buildOnboardingPage(
                  icon: Icons.schedule,
                  title: 'จัดการเวลา',
                  description: 'จัดการงานส่งอาจารย์ให้เป็นระเบียบและทันเวลา',
                ),
                buildOnboardingPage(
                  icon: Icons.format_list_bulleted,
                  title: 'จัดลำดับความสำคัญ',
                  description: 'ลากจัดลำดับงานตามความสำคัญของคุณเอง',
                ),
                buildOnboardingPage(
                  icon: Icons.emoji_events,
                  title: 'ทำให้เสร็จ',
                  description: 'ติดตามความสำเร็จและยินดีกับตัวเอง',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // AI-ASSISTED: BONUS 5 - Page indicator dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    3,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 12 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? Colors.deepPurple
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // AI-ASSISTED: BONUS 5 - Get Started button on last page
                if (_currentPage == 2)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        widget.onComplete();
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'เริ่มต้นใช้งาน',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  )
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          widget.onComplete();
                        },
                        child: const Text('ข้ามไป'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text('ถัดไป'),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
