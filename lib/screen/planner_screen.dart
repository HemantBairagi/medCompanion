import 'package:flutter/material.dart';
import 'package:med_companion/screen/create_schedule.dart';
import 'package:table_calendar/table_calendar.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Planner",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Calendar
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: DateTime.utc(2024, 10, 5),
              startingDayOfWeek: StartingDayOfWeek.sunday,
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                defaultTextStyle: const TextStyle(color: Colors.black87),
                weekendTextStyle: const TextStyle(color: Colors.black87),
              ),
              selectedDayPredicate: (day) =>
                  isSameDay(day, DateTime.utc(2024, 10, 5)),
              onDaySelected: (selectedDay, focusedDay) {},
            ),

            const SizedBox(height: 20),

            // Today's Tasks Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Today's Tasks",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.emoji_emotions, color: Colors.amber),
                    SizedBox(width: 6),
                    Text("Feeling Good"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Task Cards
            TaskCard(
              icon: Icons.science,
              title: "Anatomy Session",
              time: "9:00 AM - 11:00 AM",
              color: Colors.pink[100]!,
              completed: true,
            ),
            TaskCard(
              icon: Icons.book,
              title: "Physiology Lecture",
              time: "1:00 PM - 2:00 PM",
              color: Colors.blue[100]!,
              completed: false,
            ),
            TaskCard(
              icon: Icons.biotech,
              title: "Biochemistry Quiz",
              time: "4:00 PM - 5:00 PM",
              color: Colors.teal[100]!,
              completed: false,
            ),
            TaskCard(
              icon: Icons.folder_open,
              title: "Pathology Case Study",
              time: "7:00 PM - 8:00 PM",
              color: Colors.orange[100]!,
              completed: false,
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
           Navigator.push(context, MaterialPageRoute<void>(
                        builder: (context) =>
                             NewSchedulePage(),
                      ),);
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}

// Reusable Task Card Widget
class TaskCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String time;
  final Color color;
  final bool completed;

  const TaskCard({
    super.key,
    required this.icon,
    required this.title,
    required this.time,
    required this.color,
    this.completed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.black87),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(time, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Icon(
            completed ? Icons.check_circle : Icons.radio_button_unchecked,
            color: completed ? Colors.green : Colors.grey,
          ),
        ],
      ),
    );
  }
}
