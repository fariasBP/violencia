import 'package:flutter/material.dart';
import 'package:violencia/screens/emergency_scren.dart';
import 'package:violencia/screens/help_screen.dart';
import 'package:violencia/screens/home_screen.dart';
import 'package:violencia/screens/law_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      initialRoute: HomeScreen.route,
      routes: <String, WidgetBuilder>{
        HomeScreen.route: (_) => HomeScreen(),
        LawScreen.route: (_) => LawScreen(),
        HelpScreen.route: (_) => HelpScreen(),
        EmergencyScren.route: (_) => EmergencyScren(),
      },
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff6454B7),
          foregroundColor: Colors.white,
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
