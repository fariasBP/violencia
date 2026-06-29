import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  static const route = 'HelpScreen';
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Centros de Ayuda')),
      body: Column(
        children: [
          Expanded(child: Container(color: Colors.blue)),
          SizedBox(height: 12),
          Container(
            height: 230,
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 60,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text('Abierto'),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SLIM Central - La Paz',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('Av. 16 de Julio #1234'),
                          Text('La Paz, Bolivia'),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    SizedBox(width: 60, child: Icon(Icons.phone_outlined)),
                    SizedBox(width: 12),
                    Text('2 2852843'),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    SizedBox(
                      width: 60,
                      child: Icon(Icons.watch_later_outlined),
                    ),
                    SizedBox(width: 12),
                    Text('Lun - Vie: 08:00 - 16:00'),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    SizedBox(
                      width: 60,
                      child: Icon(Icons.location_on_outlined),
                    ),
                    SizedBox(width: 12),
                    Text('A 1.2 km de tu ubicación'),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Row(
                        children: [
                          Icon(Icons.call),
                          SizedBox(width: 8),
                          Text('Llamar'),
                        ],
                      ),
                    ),
                    SizedBox(width: 28),
                    FilledButton(
                      onPressed: () {},
                      child: Row(
                        children: [
                          Icon(Icons.location_searching_outlined),
                          SizedBox(width: 8),
                          Text('Como llegar'),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
