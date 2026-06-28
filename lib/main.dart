import 'package:flutter/material.dart';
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
      initialRoute: LawScreen.route,
      routes: <String, WidgetBuilder>{
        HomeScreen.route: (_) => HomeScreen(),
        LawScreen.route: (_) => LawScreen(),
        HelpScreen.route: (_) => HelpScreen(),
      },
    );
  }
}
