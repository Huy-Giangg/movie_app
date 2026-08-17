import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String desc;

  const InfoCard({super.key, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(title, style: TextStyle(fontSize: 16.0, color: Colors.white, fontWeight: FontWeight.bold)),
      const SizedBox(width: 8.0),
      Text(desc, style: TextStyle(fontSize: 16.0, color: Colors.white)),
    ],);
  }
}