import 'package:flutter/material.dart';

class FamiliarVoicePage extends StatefulWidget {
  final Function(int)? onNavigate;

  const FamiliarVoicePage({Key? key, this.onNavigate}) : super(key: key);

  @override
  _FamiliarVoicePageState createState() => _FamiliarVoicePageState();
}

class _FamiliarVoicePageState extends State<FamiliarVoicePage> {
  String? selectedVoice;

  List<Map<String, String>> voiceList = [
    {
      "name": "Mom",
      "description": "Reassuring and calm tone",
      "image": "assets/v2.jpeg",
    },
    {
      "name": "Best Friend",
      "description": "Friendly and cheerful",
      "image": "assets/v2.jpeg",
    },
    {
      "name": "Grandfather",
      "description": "Wise and comforting",
      "image": "assets/v2.jpeg",
    },
    {
      "name": "Partner",
      "description": "Loving and warm",
      "image": "assets/v2.jpeg",
    },
  ];

  void selectVoice(String name) {
    setState(() {
      selectedVoice = name;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name\'s voice selected!'),
        backgroundColor: Colors.lightBlueAccent,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void showAddVoiceDialog() {
    final _nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Color(0xFF205295),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text("Add New Voice",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Enter name",
                  hintStyle: TextStyle(color: Colors.white60),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white30)),
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.lightBlueAccent)),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Icons.upload_file, color: Colors.white),
                label: Text("Submit", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  if (_nameController.text.trim().isNotEmpty) {
                    setState(() {
                      voiceList.add({
                        "name": _nameController.text.trim(),
                        "description": "Custom added voice",
                        "image": "assets/v2.jpeg", // Placeholder image
                      });
                    });
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text("Voice for '${_nameController.text}' added!"),
                        backgroundColor: Colors.lightBlueAccent,
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void deleteVoice(int index) {
    setState(() {
      voiceList.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Voice deleted!'),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2C74B3),
      appBar: AppBar(
        backgroundColor: Color(0xFF144272),
        title: Text("Familiar Voices"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            widget.onNavigate?.call(1);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.navigate_before),
            onPressed: () {
              widget.onNavigate?.call(2);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (selectedVoice != null)
              Container(
                margin: EdgeInsets.only(bottom: 24),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFF144272), Color(0xFF205295)]),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.lightBlueAccent.withOpacity(0.4),
                        blurRadius: 12),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.record_voice_over,
                        color: Colors.white, size: 40),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        "$selectedVoice's voice is selected.",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    )
                  ],
                ),
              ),
            Text(
              "Choose a familiar voice",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: voiceList.length,
                itemBuilder: (context, index) {
                  final voice = voiceList[index];
                  return GestureDetector(
                    onTap: () => selectVoice(voice["name"]!),
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF205295),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black26,
                              offset: Offset(0, 2),
                              blurRadius: 6),
                        ],
                      ),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(voice["image"]!,
                              height: 50, width: 50, fit: BoxFit.cover),
                        ),
                        title: Text(voice["name"]!,
                            style: TextStyle(color: Colors.white)),
                        subtitle: Text(voice["description"]!,
                            style: TextStyle(color: Colors.white70)),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.white),
                          onPressed: () => deleteVoice(index),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: showAddVoiceDialog,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFF4682A9),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white30, width: 1),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.3),
                        blurRadius: 10,
                        offset: Offset(0, 4)),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 30),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text("Add Family Member's Voice",
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                    Icon(Icons.arrow_forward_ios,
                        color: Colors.white54, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
