import 'package:flutter/material.dart';

// Import your custom pages
import 'pages/profile_page.dart';
import 'pages/options_page.dart';
import '/pages/music_page.dart';
import 'pages/temperature_page.dart';
import 'pages/voice_integeration_page.dart';

void main() {
  runApp(CherryApp());
}

// ✅ CherryApp uses MainNavigator as the home widget
class CherryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cherry’s Wellness App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.deepPurple[900],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.deepPurple[700],
        ),
        primaryColor: Colors.deepPurple,
      ),
      home: MainNavigator(), // ✅ This should be a class, not a method
    );
  }
}

// ✅ This is a class, not a method
class MainNavigator extends StatefulWidget {
  @override
  _MainNavigatorState createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int pageIndex = 1;

  void navigateTo(int index) {
    setState(() {
      pageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget currentPage;

    switch (pageIndex) {
      case 0:
        currentPage = ProfilePage(onNavigate: navigateTo);
        break;
      case 1:
        currentPage = OptionsPage(onNavigate: navigateTo);
        break;
      case 2:
        currentPage = MusicPage(onNavigate: navigateTo);
        break;
      case 3:
        currentPage = TemperaturePage(onNavigate: navigateTo);
        break;
      case 4:
        currentPage = FamiliarVoicePage(onNavigate: navigateTo);
        break;
      default:
        currentPage = OptionsPage(onNavigate: navigateTo);
    }

    return currentPage;
  }
}
