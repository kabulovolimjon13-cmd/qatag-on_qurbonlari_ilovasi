import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SaytlarPage extends StatelessWidget {
  final List<Map<String, String>> saytlar = [
    {
      "name": "Cho‘lpon haqida sayt",
      "url": "https://uz.wikipedia.org/wiki/Cho%CA%BBlpon"
    },
    {
      "name": "Fitrat haqida sayt",
      "url": "https://uz.wikipedia.org/wiki/Fitrat"
    },
    {
      "name": "Usmon Nosir haqida sayt",
      "url": "https://uz.wikipedia.org/wiki/Usmon_Nosir"
    }
  ];

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception("Xatolik: URL ochilmadi!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Internet saytlar")),
      body: ListView.builder(
        itemCount: saytlar.length,
        itemBuilder: (context, index) {
          return Card(
              child: ListTile(
            leading: Icon(Icons.link, color: Colors.red),
            title: Text(saytlar[index]["name"]!),
            onTap: () => openUrl(saytlar[index]["url"]!),
          ));
        },
      ),
    );
  }
}
