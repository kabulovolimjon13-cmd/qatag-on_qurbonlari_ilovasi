import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bosh sahifa")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "Qatag'onlar — 1930–1950-yillar davomida Sovet Ittifoqida amalga oshirilgan "
          "siyosiy qatag‘onlar bo‘lib, minglab ziyolilar, adabiyotchilar va oddiy xalq vakillari "
          "aybsiz ravishda hibsga olingan, otib tashlangan yoki surgun qilingan.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
