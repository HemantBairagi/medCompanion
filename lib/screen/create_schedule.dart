import 'package:flutter/material.dart';

class NewSchedulePage extends StatefulWidget {
  @override
  _NewSchedulePageState createState() => _NewSchedulePageState();
}

class _NewSchedulePageState extends State<NewSchedulePage> {
  String? subject;
  String? task;
  String duration = "1 hour";
  bool isRecurring = true;
  DateTime selectedDate = DateTime(2024, 7, 5);

  List<String> durations = [
    "30 mins",
    "1 hour",
    "1.5 hours",
    "2 hours",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("New Schedule"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Subject Field
            TextField(
              decoration: InputDecoration(
                labelText: "Subject",
                hintText: "e.g., Anatomy",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => subject = val,
            ),
            SizedBox(height: 16),

            // Duration Dropdown
            DropdownButtonFormField<String>(
              value: duration,
              items: durations.map((String val) {
                return DropdownMenuItem<String>(
                  value: val,
                  child: Text(val),
                );
              }).toList(),
              decoration: InputDecoration(
                labelText: "Duration",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                if (value != null) setState(() => duration = value);
              },
            ),
            SizedBox(height: 16),

            // Task Field
            TextField(
              decoration: InputDecoration(
                labelText: "Tasks",
                hintText: "e.g., Read chapter 1, take notes",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => task = val,
              maxLines: 3,
            ),
            SizedBox(height: 16),

            // Schedule Type Toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ToggleButtons(
                  isSelected: [!isRecurring, isRecurring],
                  borderRadius: BorderRadius.circular(12),
                  selectedColor: Colors.white,
                  fillColor: Colors.orange,
                  color: Colors.black,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text("One-time"),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text("Recurring"),
                    ),
                  ],
                  onPressed: (index) {
                    setState(() {
                      isRecurring = index == 1;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 16),

            // Date Picker Grid
            Text(
              "Date",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            _buildCalendar(),

            Spacer(),

            // Create Schedule Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  // Handle schedule creation
                },
                child: Text(
                  "Create Schedule",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Simple calendar builder
  Widget _buildCalendar() {
    int daysInMonth = DateTime(2024, 7 + 1, 0).day;
    List<Widget> dayWidgets = [];

    for (int i = 1; i <= daysInMonth; i++) {
      final date = DateTime(2024, 7, i);
      bool isSelected = selectedDate.day == i;

      dayWidgets.add(
        GestureDetector(
          onTap: () => setState(() => selectedDate = date),
          child: Container(
            margin: EdgeInsets.all(4),
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? Colors.orange : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Text(
              "$i",
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black),
            ),
          ),
        ),
      );
    }

    return Column(
      children: [
        Text("July 2024", style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 8),
        Wrap(
          children: dayWidgets,
        ),
      ],
    );
  }
}
