import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool pushNotification = true;
  bool emailNotification = false;
  bool smsNotification = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // ===== APP BAR =====
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Settings", style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      // ===== BODY =====
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== NOTIFICATIONS =====
            sectionTitle("Notifications"),
            settingsCard(
              Column(
                children: [
                  switchItem(
                    "Push Notifications",
                    "Receive push notifications",
                    pushNotification,
                    (v) => setState(() => pushNotification = v),
                  ),
                  switchItem(
                    "Email Notifications",
                    "Receive email updates",
                    emailNotification,
                    (v) => setState(() => emailNotification = v),
                  ),
                  switchItem(
                    "SMS Notifications",
                    "Receive text messages",
                    smsNotification,
                    (v) => setState(() => smsNotification = v),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== ACCOUNT =====
            sectionTitle("Account"),
            settingsCard(
              Column(
                children: [
                  menuItem("Edit Profile"),
                  menuItem("Change Password"),
                  menuItem("Payment Methods"),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== PREFERENCES =====
            sectionTitle("Preferences"),
            settingsCard(
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Language"),
                        Text("English", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  switchItem(
                    "Dark Mode",
                    "",
                    darkMode,
                    (v) => setState(() => darkMode = v),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== SUPPORT =====
            sectionTitle("Support"),
            settingsCard(
              Column(
                children: [
                  menuItem("Help Center"),
                  menuItem("Terms & Conditions"),
                  menuItem("Privacy Policy"),
                ],
              ),
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),

      // ===== LOGOUT BOTTOM BAR =====
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              "Logout",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ===== SECTION TITLE =====
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ===== CARD =====
  Widget settingsCard(Widget child) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  // ===== MENU ITEM =====
  Widget menuItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  // ===== SWITCH ITEM =====
  Widget switchItem(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                if (subtitle.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeColor: Colors.blue),
        ],
      ),
    );
  }
}
