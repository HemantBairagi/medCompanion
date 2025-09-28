import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9F9F9),
      appBar: AppBar(
        title: Text("Settings"),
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

          // ACCOUNT SECTION
          Text("Account", style: sectionHeaderStyle),
          SizedBox(height: 8),
          settingsCard(
            context,
            children: [
              settingsTile(
                icon: Icons.person_outline,
                title: "Name",
                subtitle: "Elara Vance",
                onTap: () {},
              ),
              settingsTile(
                icon: Icons.photo_camera_outlined,
                title: "Profile Picture",
                subtitle: "Change your photo",
                onTap: () {},
              ),
            ],
          ),

          SizedBox(height: 24),

          // ACCESSIBILITY SECTION
          Text("Accessibility", style: sectionHeaderStyle),
          SizedBox(height: 8),
          settingsCard(
            context,
            children: [
              settingsTile(
                icon: Icons.brightness_4_outlined,
                title: "Theme",
                subtitle: "Light / Dark Mode",
                onTap: () {},
              ),
              settingsTile(
                icon: Icons.format_size,
                title: "Font Size",
                subtitle: "Adjust for readability",
                onTap: () {},
              ),
            ],
          ),

          SizedBox(height: 24),

          // LOGOUT BUTTON
          settingsCard(
            context,
            children: [
              ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text("Logout", style: TextStyle(color: Colors.red)),
                onTap: () {
                  // handle logout
                },
              ),
            ],
          ),
        ],
      ),

      // BOTTOM NAVIGATION
     
    );
  }

  // Section header text style
  final sectionHeaderStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );

  SettingsScreen({super.key});

  // Settings card container
  Widget settingsCard(BuildContext context, {required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  // Individual settings tile
  Widget settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
