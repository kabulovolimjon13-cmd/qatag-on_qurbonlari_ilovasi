import 'package:flutter/material.dart';

class ShaxslarPage extends StatelessWidget {
  final List<Map<String, String>> shaxslar = [
    {
      "name": "Cho‘lpon",
      "info": "Adabiyotimizning ulkan namoyandasi, 1938-yili qatag‘on qurboni.",
      "img": "lib/assets/chulpon.jpg"
    },
    {
      "name": "Fitrat",
      "info": "Jadidchilik harakati vakili, 1938-yil otib tashlangan.",
      "img": "lib/assets/fitrat.jpg"
    },
    {
      "name": "Usmon Nosir",
      "info": "Iste'dodli shoir, 1944-yili surgunda vafot etgan.",
      "img": "lib/assets/usmon_nosir.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Jabrlangan shaxslar")),
      body: ListView.builder(
        itemCount: shaxslar.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Image.asset(shaxslar[index]["img"]!, width: 50),
              title: Text(shaxslar[index]["name"]!),
              subtitle: Text(shaxslar[index]["info"]!),
            ),
          );
        },
      ),
    );
  }
}
