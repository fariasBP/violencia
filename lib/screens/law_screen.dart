import 'package:flutter/material.dart';
import 'package:violencia/models/laws_model.dart';
import 'package:violencia/screens/details_screen.dart';
import 'package:violencia/widgets/tle2_widget.dart';

class LawScreen extends StatelessWidget {
  static const route = 'LawScreen';
  LawScreen({super.key});

  final List<Map<dynamic, dynamic>> data = [
    {
      'title': 'Principios y definiciones',
      'subtitle': 'Art. 1 - 6',
      'body': [
        {'type': 'title', 'text': 'ARTÍCULO 3. (PRIORIDAD NACIONAL)'},
        {
          'type': 'section',
          'text':
              'I. El Estado Plurinacional de Bolivia asume como prioridad la erradicación de la violencia hacia las mujeres, por ser una de las formas más extremas de discriminación en razón de género.',
        },
        {'type': 'subtitle', 'text': "Este es un subtitulo"},
        {
          'type': 'section',
          'text':
              'II. Los Órganos del Estado y todas las instituciones públicas, adoptarán las medidas y políticas necesarias, asignando los recursos económicos y humanos suficientes con carácter obligatorio.',
        },
        {
          'type': 'section',
          'text':
              'III. Las Entidades Territoriales Autónomas, en el marco de sus  competencias y responsabilidades constitucionales, asignarán los recursos humanos y económicos destinados a la implementación de políticas, programas y proyectos destinados a erradicar todas las formas de violencia hacia las mujeres.',
        },
      ],
    },
    {
      'title': 'Derechos de la Mujer',
      'subtitle': 'Art. 7 - 13',
      'body': [
        {'type': 'title', 'text': 'este es el texto 2'},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ley 348')),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(top: 16, bottom: 8),
            height: 200,
            child: Image.asset('lib/assets/img/senora.png'),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: LawsModel.fromList(data)
                    .map(
                      (e) => Tile2Widget(
                        title: e.title,
                        subtitle: e.subtitle,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailsScreen(
                                titleAppbar: e.title,
                                body: e.body,
                              ),
                            ),
                          );
                        },
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
