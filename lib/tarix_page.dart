import 'package:flutter/material.dart';

class TarixPage extends StatelessWidget {
  final List<String> tarix = [
    "1930-yil – Sovetlar tomonidan massiv hibslar boshlandi.",
    "1937–1938-yillar – ‘Qora yillar’, eng ko‘p otishlar amalga oshirildi.",
    "1938–1945 – O‘zbek ziyolilari ommaviy surgun qilindi.",
    "1956-yil – Qatag‘on qurbonlari oqlandi."
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tarixiy davrlar")),
      body: ListView.builder(
        itemCount: tarix.length,
        itemBuilder: (context, index) {
          return Card(
              child: ListTile(
            leading: Icon(Icons.star, color: Colors.red),
            title: Text(tarix[index]),
          ));
        },
      ),
    );
  }
}
