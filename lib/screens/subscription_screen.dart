import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  Future<void> saveSubscription(BuildContext context, String plan) async {
    await FirebaseFirestore.instance.collection('subscriptions').add({
      'product': 'TaskMaster',
      'plan': plan,
      'createdAt': FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$plan plan selected and saved to Firebase'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                'Choose Your Plan',
                style: TextStyle(
                  fontSize: 31,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1F2430),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Unlock unlimited task lists, advanced reminders, priority sorting, and monthly productivity reports.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 15.5,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 35),

              _PlanCard(
                title: 'Monthly Plan',
                price: '\$5',
                period: '/ month',
                badge: 'Flexible',
                icon: Icons.calendar_month_rounded,
                highlighted: false,
                onTap: () => saveSubscription(context, 'Monthly'),
              ),

              const SizedBox(height: 18),

              _PlanCard(
                title: 'Yearly Plan',
                price: '\$50',
                period: '/ year',
                badge: 'Best Value',
                icon: Icons.workspace_premium_rounded,
                highlighted: true,
                onTap: () => saveSubscription(context, 'Yearly'),
              ),

              const Spacer(),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lock_rounded,
                      color: Color(0xFF5B6CFF),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Secure subscription screen connected with Firebase backend.',
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String period;
  final String badge;
  final IconData icon;
  final bool highlighted;
  final VoidCallback onTap;

  const _PlanCard({
    required this.title,
    required this.price,
    required this.period,
    required this.badge,
    required this.icon,
    required this.highlighted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color mainColor =
    highlighted ? Colors.white : const Color(0xFF5B6CFF);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: highlighted
              ? const LinearGradient(
            colors: [
              Color(0xFF5B6CFF),
              Color(0xFF8E54E9),
            ],
          )
              : null,
          color: highlighted ? null : Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF5B6CFF).withOpacity(0.16),
              blurRadius: 25,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: highlighted
                    ? Colors.white.withOpacity(0.18)
                    : const Color(0xFF5B6CFF).withOpacity(0.10),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: mainColor, size: 32),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    badge,
                    style: TextStyle(
                      color: highlighted ? Colors.white70 : Colors.grey[600],
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    title,
                    style: TextStyle(
                      color: highlighted ? Colors.white : const Color(0xFF1F2430),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          color: mainColor,
                          fontSize: 27,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        period,
                        style: TextStyle(
                          color: highlighted ? Colors.white70 : Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,
              color: mainColor,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}