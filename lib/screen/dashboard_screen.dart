import 'package:flutter/material.dart';
import 'package:med_companion/screen/flashcard_screen.dart';
import 'package:med_companion/screen/motivation_screen.dart';
import 'package:med_companion/screen/planner_screen.dart';
import 'package:med_companion/screen/setting_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Dashboard",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
           IconButton(
            icon: const Icon(Icons.headphones, color: Colors.black87),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (context) => MotivationalNotesScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person, color: Colors.black87),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (context) => SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today’s Goals
            const Text(
              "Today's Goals",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            GoalCard(
              icon: Icons.menu_book,
              title: "Anatomy Study",
              progress: 2,
              total: 5,
            ),
            GoalCard(
              icon: Icons.science,
              title: "Physiology Review",
              progress: 1,
              total: 3,
            ),
            GoalCard(
              icon: Icons.biotech,
              title: "Biochemistry Notes",
              progress: 0,
              total: 2,
            ),

            const SizedBox(height: 20),

            // Quote of the Day
            const Text(
              "Quote of the Day",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "Embrace the journey,\nevery step counts.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Quick Access
            const Text(
              "Quick Access",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => const FlashcardsScreen(),
                      ),
                    );
                  },
                  child: QuickAccessItem(
                    icon: Icons.style,
                    label: "Flashcards",
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => const PlannerScreen(),
                      ),
                    );
                  },
                  child: QuickAccessItem(
                    icon: Icons.event_note,
                    label: "Planner",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: const [
                  Icon(Icons.palette, color: Colors.green, size: 32),
                  SizedBox(height: 6),
                  Text(
                    "Art Corner",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable GoalCard Widget
class GoalCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final int progress;
  final int total;

  const GoalCard({
    super.key,
    required this.icon,
    required this.title,
    required this.progress,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    double value = progress / total;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.blueGrey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: value,
                  backgroundColor: Colors.grey[200],
                  color: Colors.blue,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            "$progress/$total",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// Reusable Quick Access Item
class QuickAccessItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const QuickAccessItem({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 36, color: Colors.black87),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.black87)),
      ],
    );
  }
}
