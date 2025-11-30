import 'package:flutter/material.dart';

class FotoPage extends StatelessWidget {
  final List<String> fotos = [
    "lib/assets/arxiv1.jpg",
    "lib/assets/arxiv2.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Foto va arxivlar")),
      body: ListView.builder(
        itemCount: fotos.length,
        itemBuilder: (context, index) {
          return Card(
            child: Image.asset(fotos[index]),
          );
        },
      ),
    );
  }
}
