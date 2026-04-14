import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

// Mock FoodItem class for UI preview
class MockFoodItem {
  final String name;
  final int calories;
  final DateTime timestamp;

  MockFoodItem({required this.name, required this.calories, required this.timestamp});
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock user data
    const String userName = 'Damian Wayne';
    
    // Mock food items for UI preview
    final List<MockFoodItem> foodItems = [
      MockFoodItem(name: 'Avocado Toast', calories: 350, timestamp: DateTime.now()),
      MockFoodItem(name: 'Greek Yogurt', calories: 150, timestamp: DateTime.now().subtract(const Duration(hours: 2))),
      MockFoodItem(name: 'Grilled Chicken Salad', calories: 450, timestamp: DateTime.now().subtract(const Duration(hours: 5))),
      MockFoodItem(name: 'Protein Shake', calories: 200, timestamp: DateTime.now().subtract(const Duration(days: 1))),
    ];

    // Calculate total calories for "today" from mock data
    final now = DateTime.now();
    final totalCalories = foodItems
        .where((item) => item.timestamp.day == now.day)
        .fold<int>(0, (sum, item) => sum + item.calories);
    
    const int dailyGoal = 2000;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, $userName! 👋',
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: -0.5),
                            ),
                            Text('Track your progress today', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
                          ],
                        ),
                        const CircleAvatar(
                          backgroundColor: Color(0xFFF1F5F9),
                          child: Icon(LucideIcons.bell, color: Color(0xFF64748B), size: 20),
                        )
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Calorie Progress Card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF10B981), Color(0xFF059669)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF10B981).withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Daily Calories', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                                child: const Icon(LucideIcons.flame, color: Colors.white, size: 20),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '$totalCalories',
                                style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                '/ $dailyGoal kcal',
                                style: TextStyle(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: (totalCalories / dailyGoal).clamp(0.0, 1.0),
                              backgroundColor: Colors.white.withOpacity(0.2),
                              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                              minHeight: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Recent Scans', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
                        Text('See All', style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Recent Scans List
            SliverPadding(
              padding: const EdgeInsets.only(bottom: 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final food = foodItems[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFF1F5F9)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: const Color(0xFF10B981).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(15)
                          ),
                          child: const Icon(LucideIcons.apple, color: Color(0xFF10B981)),
                        ),
                        title: Text(
                            food.name,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            DateFormat('MMM dd, hh:mm a').format(food.timestamp),
                            style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                          ),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                                '${food.calories}',
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Color(0xFF0F172A))
                            ),
                            const Text('kcal', style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: foodItems.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}