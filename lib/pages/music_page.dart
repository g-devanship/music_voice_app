import 'package:flutter/material.dart';

class MusicPage extends StatefulWidget {
  final Function(int)? onNavigate;

  const MusicPage({Key? key, this.onNavigate}) : super(key: key);

  @override
  _MusicPageState createState() => _MusicPageState();
}

class _MusicPageState extends State<MusicPage> {
  String currentImage = "assets/v1.jpg";
  String currentDescription = "Prototype Voice: Pallavi's Voice";
  String currentPath = "assets/v1.mp3";
  bool isToggled = false;

  List<Map<String, String>> voiceList = [
    {
      "title": "Voice 1: PALLAVI",
      "description": "Pallavi's Voice",
      "image": "assets/v1.jpg",
      "audio": "assets/v1.mp3"
    },
    {
      "title": "Voice 2: BHAVITHA",
      "description": "Bhavitha's Voice",
      "image": "assets/v2.jpeg",
      "audio": "assets/v2.mp3"
    },
    {
      "title": "Voice 3: BHAVITHA",
      "description": "Bhavitha's Voice",
      "image": "assets/v2.jpeg",
      "audio": "assets/v2.mp3"
    },
    {
      "title": "Voice 4: PALLAVI",
      "description": "Pallavi's Voice",
      "image": "assets/v1.jpg",
      "audio": "assets/v1.mp3"
    },
  ];

  void updateCurrentVoice(Map<String, String> voice) {
    setState(() {
      currentImage = voice["image"]!;
      currentDescription = voice["description"]!;
      currentPath = voice["audio"]!;
      isToggled = !isToggled;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Now Playing: ${voice["title"]}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A2647),
      appBar: AppBar(
        backgroundColor: Color(0xFF144272),
        title: Text("Voice Prototype"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => widget.onNavigate?.call(1),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.navigate_next),
            onPressed: () => widget.onNavigate?.call(3),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0xFF144272),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueAccent.withOpacity(0.2),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.asset(
                      currentImage,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          currentDescription,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.skip_previous, color: Colors.white54),
                            SizedBox(width: 20),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isToggled = !isToggled;
                                });
                              },
                              child: Icon(
                                isToggled
                                    ? Icons.pause_circle_filled
                                    : Icons.play_circle_fill,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 20),
                            Icon(Icons.skip_next, color: Colors.white54),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 30),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Voice List",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: voiceList.length,
                itemBuilder: (context, index) {
                  final voice = voiceList[index];
                  return GestureDetector(
                    onTap: () => updateCurrentVoice(voice),
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF144272),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.blueAccent.withOpacity(0.1),
                              blurRadius: 6),
                        ],
                      ),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            voice["image"]!,
                            height: 50,
                            width: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          voice["title"]!,
                          style: TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          voice["description"]!,
                          style: TextStyle(color: Colors.white60),
                        ),
                        trailing:
                            Icon(Icons.favorite_border, color: Colors.white54),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
