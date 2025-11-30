import 'package:flutter/material.dart';
import 'home_page.dart';
import 'tarix_page.dart';
import 'shaxslar_page.dart';
import 'saytlar_page.dart';
import 'foto_page.dart';

void main() {
  runApp(QatagonApp());
}

class QatagonApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qatag\'onlar tarixi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.red),
      home: MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  final List<MenuItem> menuItems = [
    MenuItem("Bosh sahifa", Icons.home, HomePage()),
    MenuItem("Tarixiy davrlar", Icons.history, TarixPage()),
    MenuItem("Jabrlangan shaxslar", Icons.people, ShaxslarPage()),
    MenuItem("Internet saytlar", Icons.link, SaytlarPage()),
    MenuItem("Foto va arxivlar", Icons.photo, FotoPage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Qatag'onlar tarixi")),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(menuItems[index].icon, color: Colors.red, size: 28),
              title: Text(menuItems[index].title),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => menuItems[index].page));
              },
            ),
          );
        },
      ),
    );
  }
}

class MenuItem {
  final String title;
  final IconData icon;
  final Widget page;

  MenuItem(this.title, this.icon, this.page);
}
