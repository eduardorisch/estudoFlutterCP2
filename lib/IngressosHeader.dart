import 'package:flutter/material.dart';

class Ingressosheader extends StatelessWidget {
  const Ingressosheader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(Icons.sports_soccer),
      Text("Ingressos para o Jogo",
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    ],);
  }
}
