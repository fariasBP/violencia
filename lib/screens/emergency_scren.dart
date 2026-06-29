import 'package:flutter/material.dart';

class EmergencyScren extends StatelessWidget {
  static const route = 'EmergencyScren';
  const EmergencyScren({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Emergencia'), backgroundColor: Colors.red),
      backgroundColor: Colors.red,
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 12),
            Icon(Icons.warning, color: Colors.white, size: 92),
            SizedBox(height: 12),
            Text(
              '¿Necesitas ayuda inmediata?',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
            SizedBox(height: 12),
            Text(
              'Pulsa el boton para pedir ayuda',
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(height: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(150),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.call, color: Colors.red, size: 70),
                        Text(
                          'PEDIR AYUDA',
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
