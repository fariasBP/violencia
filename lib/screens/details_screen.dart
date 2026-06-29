import 'package:flutter/material.dart';
import 'package:violencia/models/laws_model.dart';

class DetailsScreen extends StatelessWidget {
  static const route = 'DetailsScreen';
  const DetailsScreen({
    super.key,
    required this.titleAppbar,
    required this.body,
  });

  final String titleAppbar;
  final List<Map> body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titleAppbar)),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: BodyModels.fromList(body).map((e) {
              if (e.type == 'title') {
                return Container(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    e.text,
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              } else if (e.type == 'subtitle') {
                return Container(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Text(
                    e.text,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              }
              return Container(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(e.text),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
