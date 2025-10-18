import 'package:flutter/material.dart';
import 'dart:math';

class OptionsPage extends StatefulWidget {
  final Function(int)? onNavigate;

  const OptionsPage({Key? key, this.onNavigate}) : super(key: key);

  @override
  _OptionsPageState createState() => _OptionsPageState();
}

class _OptionsPageState extends State<OptionsPage> {
  final List<String> positiveQuotes = [
    "You are capable of amazing things. Never forget the power within you to overcome, to grow, and to shine—especially when you believe in yourself.",
    "Believe in yourself and all that you are. Know that there is something inside you that is greater than any obstacle you face.",
    "The best time for new beginnings is now. Your future is created by what you do today, not tomorrow—so take the first step boldly.",
    "Every day is a second chance. Let go of yesterday’s struggles and start fresh with hope, determination, and purpose.",
    "Your only limit is your mind. When you train it to see the good, to push forward, and to believe, the impossible becomes possible.",
    "Stay positive, work hard, and make it happen. Dreams are not made by luck—they're built by dedication, vision, and courage.",
    "Believe you can and you're halfway there. Confidence doesn’t come from always being right—it comes from not fearing to be wrong.",
    "Do something today that your future self will thank you for. Small steps lead to big changes when taken with intention and heart."
  ];

  late String currentQuote;
  bool darkMode = false;
  bool notificationsEnabled = false;
  bool privacyOn = false;

  @override
  void initState() {
    super.initState();
    currentQuote = _getRandomQuote();
  }

  String _getRandomQuote() {
    final random = Random();
    return positiveQuotes[random.nextInt(positiveQuotes.length)];
  }

  void _refreshQuote() {
    setState(() {
      currentQuote = _getRandomQuote();
    });
  }

  void _showProfileDetails(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("How are you doing today?"),
        backgroundColor: Colors.blue,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkMode ? Color(0xFF1C1C1C) : Color(0xFF0A2647),
      appBar: AppBar(
        title: Text("Options"),
        backgroundColor: darkMode ? Colors.black : Color(0xFF144272),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            GestureDetector(
              onTap: () => _showProfileDetails(context),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Colors.blue, Colors.lightBlueAccent]),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.4),
                        blurRadius: 8),
                  ],
                ),
                child: Container(
                  width: double.infinity, // full horizontal width
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.account_circle, color: Colors.white, size: 48),
                      SizedBox(height: 12),
                      Text(
                        "Devanshi Gupta",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Student, IIIT Jabalpur",
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),

            // Quote Section
            Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Color(0xFF205295),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    "Your Positive Quote",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 500),
                    child: Text(
                      currentQuote,
                      key: ValueKey(currentQuote),
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 10),
                  TextButton.icon(
                    onPressed: _refreshQuote,
                    icon: Icon(Icons.refresh, color: Colors.white70),
                    label: Text("Inspire Me Again",
                        style: TextStyle(color: Colors.white70)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Mood Section
            Text(
              "How are you feeling today?",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                moodEmoji("Good", "😊", Colors.green),
                moodEmoji("Neutral", "😐", Colors.yellow),
                moodEmoji("Bad", "😔", Colors.red),
              ],
            ),
            SizedBox(height: 30),

            // Navigation Section
            Text(
              "Navigation",
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 10),
            buildNavButton("Profile Page", Icons.person, 0),
            buildNavButton("Music Player", Icons.music_note, 2),
            buildNavButton("Temperature Control", Icons.thermostat, 3),
            buildNavButton("Voice Integration", Icons.mic, 4),
            SizedBox(height: 30),

            // Settings Section
            Text(
              "Settings",
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 10),
            buildSettingTile(
              "Dark Mode",
              Icons.dark_mode,
              darkMode,
              (value) => setState(() => darkMode = value),
            ),
            buildSettingTile(
              "Notification Alerts",
              Icons.notifications,
              notificationsEnabled,
              (value) => setState(() => notificationsEnabled = value),
            ),
            buildSettingTile(
              "Privacy Settings",
              Icons.lock,
              privacyOn,
              (value) => setState(() => privacyOn = value),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNavButton(String title, IconData icon, int pageIndex) {
    return GestureDetector(
      onTap: () {
        if (widget.onNavigate != null) {
          widget.onNavigate!(pageIndex);
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient:
              LinearGradient(colors: [Colors.blue.shade600, Colors.blueAccent]),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.3),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            SizedBox(width: 16),
            Expanded(
              child: Text(title,
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
          ],
        ),
      ),
    );
  }

  Widget buildSettingTile(
      String label, IconData icon, bool value, Function(bool) onChanged) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Color(0xFF144272),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.blueAccent.withOpacity(0.2), blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70),
          SizedBox(width: 16),
          Expanded(child: Text(label, style: TextStyle(color: Colors.white))),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.blueAccent,
          ),
        ],
      ),
    );
  }

  Widget moodEmoji(String label, String emoji, Color color) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    "You selected: $label. ${label == "Good" ? "Keep smiling!" : label == "Neutral" ? "Hope your day gets better!" : "Sending hugs!"}"),
                backgroundColor: color,
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: CircleAvatar(
            radius: 30,
            backgroundColor: color.withOpacity(0.8),
            child: Text(emoji, style: TextStyle(fontSize: 26)),
          ),
        ),
        SizedBox(height: 6),
        Text(label, style: TextStyle(color: Colors.white70)),
      ],
    );
  }
}
