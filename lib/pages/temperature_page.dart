import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

class TemperaturePage extends StatefulWidget {
  final Function(int)? onNavigate;

  const TemperaturePage({Key? key, this.onNavigate}) : super(key: key);

  @override
  _TemperaturePageState createState() => _TemperaturePageState();
}

class _TemperaturePageState extends State<TemperaturePage> {
  final List<String> levels = ["Low", "Normal", "High"];
  int selectedLevelIndex = 1;
  late Timer _timer;
  double currentTemperature = 22.0;
  double minTemperature = 16.0;
  double maxTemperature = 30.0;
  double temperatureChangeRate = 0.2;

  List<Map<String, String>> questionsAndAnswers = [
    {
      'question': 'Why should we stay positive even during tough times?',
      'answer':
          'Because positivity builds resilience and helps us find solutions instead of getting stuck in problems.'
    },
    {
      'question': 'How does a positive mindset affect our daily life?',
      'answer':
          'It improves our mood, relationships, and even boosts productivity and health.'
    },
    {
      'question': 'What’s the power of positive thinking?',
      'answer':
          'It shapes how we interpret the world and empowers us to take hopeful, constructive actions.'
    },
  ];

  List<bool> _isAnswerVisible = [false, false, false];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
        Duration(seconds: 1), (Timer t) => _simulateTemperature());
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _simulateTemperature() {
    setState(() {
      currentTemperature +=
          (Random().nextBool() ? 1 : -1) * temperatureChangeRate;
      if (currentTemperature < minTemperature) {
        currentTemperature = minTemperature;
      } else if (currentTemperature > maxTemperature) {
        currentTemperature = maxTemperature;
      }
    });
  }

  void nextLevel() {
    setState(() {
      selectedLevelIndex = (selectedLevelIndex + 1) % levels.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentLevel = levels[selectedLevelIndex];

    return Scaffold(
      backgroundColor: Color(0xFF2C74B3),
      appBar: AppBar(
        backgroundColor: Color(0xFF144272),
        title: Text("Temperature Control"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            widget.onNavigate?.call(1);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.navigate_next),
            onPressed: () {
              widget.onNavigate?.call(4);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              "Threshold Temperature: 40°C",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            GestureDetector(
              onTap: nextLevel,
              child: CustomPaint(
                painter: DialPainter(levelIndex: selectedLevelIndex),
                child: Container(
                  height: 250,
                  width: 250,
                  alignment: Alignment.center,
                  child: Text(
                    currentTemperature.toStringAsFixed(1) + "°C",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: questionsAndAnswers.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.blue[300]?.withOpacity(0.5),
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(
                        questionsAndAnswers[index]['question']!,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: _isAnswerVisible[index]
                          ? Text(
                              questionsAndAnswers[index]['answer']!,
                              style: TextStyle(color: Colors.white70),
                            )
                          : null,
                      trailing: Icon(
                        _isAnswerVisible[index]
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: Colors.white,
                      ),
                      onTap: () {
                        setState(() {
                          _isAnswerVisible[index] = !_isAnswerVisible[index];
                        });
                      },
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

class DialPainter extends CustomPainter {
  final int levelIndex;

  DialPainter({required this.levelIndex});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final basePaint = Paint()
      ..color = Colors.blue[900]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18;

    final arcPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.lightBlueAccent, Colors.blueAccent],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 22
      ..strokeCap = StrokeCap.round;

    final angle = 2 * pi / 3 * levelIndex + pi / 3;

    canvas.drawCircle(center, radius - 10, basePaint);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 10),
      -pi / 2,
      angle,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
