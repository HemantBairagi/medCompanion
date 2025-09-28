import 'package:flutter/material.dart';

class MotivationalNotesScreen extends StatelessWidget {
  final List<String> noteTitles = [
    "Embrace the Journey",
    "You're a Star!",
    "Art Heals",
    "Future Dr. Suman",
  ];

  final List<Map<String, String>> loveBombs = [
    {
      "title": "Happy Birthday!",
      "subtitle": "October 26, 2024 - A special note just for you!",
      "icon": "cake",
    },
    {
      "title": "Midterm Success",
      "subtitle": "November 15, 2024 - Unlocks after your exam!",
      "icon": "star",
    },
    {
      "title": "Holiday Cheer",
      "subtitle": "December 25, 2024 - A festive surprise!",
      "icon": "celebration",
    },
  ];

 MotivationalNotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFDFDFD),
      appBar: AppBar(
        title: Text("Motivational Notes"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            "Daily Dose of Inspiration",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 12),

          // Inspirational Notes Section
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text("Pick a Note!",
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16)),
                    Spacer(),
                    Icon(Icons.casino, color: Colors.orange),
                  ],
                ),
                SizedBox(height: 12),
                ...noteTitles.map((title) => ExpansionTile(
                      title: Text(
                        title,
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            "This is an inspiring message from \"$title\".",
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                        ),
                        SizedBox(height: 8),
                      ],
                    )),
              ],
            ),
          ),

          SizedBox(height: 24),

          // Love Bombs Section
          Text(
            "Surprise Love Bombs",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 12),
          ...loveBombs.map((bomb) => Container(
                margin: EdgeInsets.only(bottom: 12),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.orange.shade100,
                      child: Icon(
                        _getIconForKey(bomb["icon"]!),
                        color: Colors.orange,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bomb["title"]!,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            bomb["subtitle"]!,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  IconData _getIconForKey(String key) {
    switch (key) {
      case 'cake':
        return Icons.cake;
      case 'star':
        return Icons.star;
      case 'celebration':
        return Icons.celebration;
      default:
        return Icons.favorite;
    }
  }
}
