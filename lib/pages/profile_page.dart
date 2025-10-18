import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final Function(int)? onNavigate;

  const ProfilePage({Key? key, this.onNavigate}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _currentMoodIndex = 2;
  bool _isEditing = false;

  final List<String> _moods = [
    "😔 Stressed",
    "😕 Anxious",
    "😐 Neutral",
    "🙂 Good",
    "😊 Great"
  ];

  String _userInput = "";
  bool _showWellBeingDialog = false;

  // Editable fields
  String _name = "Devanshi Gupta";
  String _age = "21";
  String _college = "IIIT Jabalpur";
  String _focus = "Time Management";

  final List<Map<String, dynamic>> _wellBeingQuestions = [
    {
      "question": "How would you rate your sleep quality this week?",
      "options": ["Poor", "Fair", "Good", "Excellent"]
    },
    {
      "question": "Have you felt supported by friends/family recently?",
      "options": ["Not at all", "Somewhat", "Moderately", "Very much"]
    },
    {
      "question": "How often have you felt joy this week?",
      "options": ["Rarely", "Sometimes", "Often", "Most of the time"]
    }
  ];

  int _currentQuestionIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A2647),
      appBar: AppBar(
        backgroundColor: Color(0xFF144272),
        title: Text("Well-Being Profile"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => widget.onNavigate?.call(1),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.navigate_next),
            onPressed: () => widget.onNavigate?.call(2),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Color(0xFF2C74B3).withOpacity(0.3),
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getMoodColor(_currentMoodIndex),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _moods[_currentMoodIndex].split(' ')[1],
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                _name,
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  icon: Icon(_isEditing ? Icons.check : Icons.edit,
                      color: Colors.white),
                  label: Text(
                    _isEditing ? "Save" : "Edit",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    setState(() => _isEditing = !_isEditing);
                    if (!_isEditing) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("Profile updated!"),
                        backgroundColor: Color(0xFF2C74B3),
                      ));
                    }
                  },
                ),
              ),
              buildInfoTile("Age", _age, (val) => _age = val),
              buildInfoTile("College", _college, (val) => _college = val),
              buildInfoTile("Last Counseling", "2 weeks ago", null),
              buildInfoTile("Stress Level", _getStressLevel(), null),
              buildInfoTile("Sleep Hours", "6.5 (avg)", null),
              buildInfoTile("Current Focus", _focus, (val) => _focus = val),
              SizedBox(height: 30),

              // Mood Tracker
              _buildMoodTracker(),

              SizedBox(height: 30),

              // Reflection Journal
              _buildReflectionJournal(),

              SizedBox(height: 30),

              // Navigation Buttons
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  glowingNavButton("Resources", Icons.import_contacts, 1),
                  glowingNavButton("Familiar Voice", Icons.self_improvement, 2),
                  glowingNavButton("Warmth", Icons.people, 3),
                  glowingNavButton("Add Voice", Icons.add_alert_outlined, 4),
                ],
              ),

              if (_showWellBeingDialog) _buildWellBeingDialog(),
            ],
          ),
        ),
      ),
    );
  }

  String _getStressLevel() {
    if (_currentMoodIndex <= 1) return "High";
    if (_currentMoodIndex == 2) return "Moderate";
    return "Low";
  }

  Color _getMoodColor(int index) {
    switch (index) {
      case 0:
        return Color(0xFFE74C3C);
      case 1:
        return Color(0xFFE67E22);
      case 2:
        return Color(0xFFF1C40F);
      case 3:
        return Color(0xFF2ECC71);
      case 4:
        return Color(0xFF3498DB);
      default:
        return Colors.grey;
    }
  }

  void _showWellBeingCheckIn() {
    setState(() {
      _showWellBeingDialog = true;
      _currentQuestionIndex = 0;
    });
  }

  Widget buildInfoTile(
      String label, String value, void Function(String)? onChanged) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Color(0xFF144272).withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFF2C74B3).withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.white70)),
          _isEditing && onChanged != null
              ? SizedBox(
                  width: 120,
                  child: TextField(
                    onChanged: onChanged,
                    controller: TextEditingController(text: value),
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                    ),
                  ),
                )
              : Text(value,
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildMoodTracker() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF144272),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.2),
            blurRadius: 10,
          ),
        ],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            "How are you feeling today?",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(5, (index) {
              return GestureDetector(
                onTap: () => setState(() => _currentMoodIndex = index),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _currentMoodIndex == index
                        ? _getMoodColor(index).withOpacity(0.3)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(_moods[index].split(' ')[0],
                          style: TextStyle(fontSize: 24)),
                      Text(_moods[index].split(' ')[1],
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: 16),
          if (_currentMoodIndex <= 2)
            OutlinedButton(
              onPressed: _showWellBeingCheckIn,
              child: Text("Want to talk about it?",
                  style: TextStyle(color: Colors.white)),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white54),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildReflectionJournal() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF144272),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Daily Reflection",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500)),
          SizedBox(height: 10),
          Text("What's one thing you're grateful for today?",
              style: TextStyle(color: Colors.white70)),
          SizedBox(height: 10),
          TextField(
            onChanged: (value) => _userInput = value,
            decoration: InputDecoration(
              hintText: "Type your thoughts here...",
              hintStyle: TextStyle(color: Colors.white54),
              filled: true,
              fillColor: Color(0xFF0A2647),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            style: TextStyle(color: Colors.white),
            maxLines: 3,
          ),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: _userInput.isEmpty
                  ? null
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Reflection saved. Thank you!"),
                          backgroundColor: Color(0xFF2C74B3),
                        ),
                      );
                      setState(() => _userInput = "");
                    },
              child: Text("Save"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF2C74B3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWellBeingDialog() {
    return Dialog(
      backgroundColor: Color(0xFF144272),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Well-being Check-in",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text(_wellBeingQuestions[_currentQuestionIndex]["question"],
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center),
            SizedBox(height: 20),
            Column(
              children: List.generate(
                _wellBeingQuestions[_currentQuestionIndex]["options"].length,
                (index) => RadioListTile<String>(
                  title: Text(
                      _wellBeingQuestions[_currentQuestionIndex]["options"]
                          [index],
                      style: TextStyle(color: Colors.white)),
                  value: _wellBeingQuestions[_currentQuestionIndex]["options"]
                      [index],
                  groupValue: null,
                  onChanged: (value) {
                    if (_currentQuestionIndex <
                        _wellBeingQuestions.length - 1) {
                      setState(() => _currentQuestionIndex++);
                    } else {
                      setState(() => _showWellBeingDialog = false);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Thank you for your responses!"),
                          backgroundColor: Color(0xFF2C74B3),
                        ),
                      );
                    }
                  },
                  activeColor: Color(0xFF2C74B3),
                ),
              ),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () => setState(() => _showWellBeingDialog = false),
              child: Text("Skip", style: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
      ),
    );
  }

  Widget glowingNavButton(String label, IconData icon, int pageIndex) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => widget.onNavigate?.call(pageIndex),
          child: Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Color(0xFF2C74B3), Color(0xFF205295)]),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF2C74B3).withOpacity(0.5),
                  blurRadius: 8,
                  spreadRadius: 1,
                )
              ],
            ),
            child: Icon(icon, color: Colors.white),
          ),
        ),
        SizedBox(height: 6),
        Text(label, style: TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}
