import 'package:flutter/material.dart';
import 'package:violencia/screens/emergency_scren.dart';
import 'package:violencia/screens/help_screen.dart';
import 'package:violencia/screens/law_screen.dart';
import 'package:violencia/widgets/tile_widget.dart';

class HomeScreen extends StatelessWidget {
  static const route = 'HomeScreen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Color(0xff6454B7),
            width: double.infinity,
            height: 250,
            child: Column(
              children: [
                SizedBox(
                  height: 150,
                  child: Image.asset(
                    'lib/assets/img/escudo.png',
                    fit: BoxFit.cover,
                  ),
                ),
                Text(
                  'Protección Mujer',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Conoce tus derechos y',
                  style: TextStyle(color: Colors.white),
                ),
                Text('encuentra ayuda', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          Column(
            children: [
              TileWidget(
                title: 'Ley348',
                subtitle:
                    'Conoce la Ley Integral para Garantizar a las Mujeres una vida libre de Violencia',
                icon: Icons.people,
                color: Colors.deepPurpleAccent,
                onTap: () => Navigator.pushNamed(context, LawScreen.route),
              ),
              TileWidget(
                title: 'Centro de Ayuda',
                subtitle: 'Encuentre oficinas y centros de apoyo cerca de ti',
                icon: Icons.location_on,
                color: Colors.green,
                onTap: () => Navigator.pushNamed(context, HelpScreen.route),
              ),
              TileWidget(
                title: 'Asistente Virtual',
                subtitle: 'Resuelve tus dudas sobre la ley y rutas de atención',
                icon: Icons.chat_bubble_rounded,
                color: Colors.blue,
              ),
              TileWidget(
                title: 'Emergencia',
                subtitle: '¿Necesitas ayuda inmediata? Pulsa para pedir ayuda?',
                icon: Icons.people,
                color: Colors.deepPurpleAccent,
                onTap: () => Navigator.pushNamed(context, EmergencyScren.route),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
