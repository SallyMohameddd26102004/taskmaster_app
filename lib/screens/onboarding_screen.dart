import 'package:flutter/material.dart';
import '../widgets/onboarding_page.dart';
import 'subscription_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  final pages = const [
    OnboardingPage(
      icon: Icons.task_alt_rounded,
      title: 'Welcome to TaskMaster',
      description:
      'Plan your personal and professional tasks in one clean and simple place.',
    ),
    OnboardingPage(
      icon: Icons.notifications_active_rounded,
      title: 'Never Miss a Deadline',
      description:
      'Set deadlines, priorities, and smart reminders for every important task.',
    ),
    OnboardingPage(
      icon: Icons.insights_rounded,
      title: 'Track Your Productivity',
      description:
      'Review monthly reports and understand how well you are completing your goals.',
    ),
  ];

  void nextPage() {
    if (currentIndex == pages.length - 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SubscriptionScreen()),
      );
    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FF),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF5B6CFF),
                        Color(0xFF8E54E9),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'TaskMaster',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2430),
                  ),
                ),
              ],
            ),

            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (index) {
                  setState(() => currentIndex = index);
                },
                children: pages,
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                    (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentIndex == index ? 28 : 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? const Color(0xFF5B6CFF)
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: ElevatedButton(
                onPressed: nextPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B6CFF),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 58),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  shadowColor: const Color(0xFF5B6CFF).withOpacity(0.4),
                ),
                child: Text(
                  currentIndex == pages.length - 1
                      ? 'Start Premium'
                      : 'Next',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}