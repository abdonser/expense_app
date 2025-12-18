import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../app/app_color.dart';

class CustomCard extends StatelessWidget {
  Icon icon;
  String title;
  String value;
  String subTitle;
  CustomCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.mainColor,
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: icon,
        title: Text(title),
        subtitle: Text(subTitle),
        trailing: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(value,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red),),
        const Text("2025-12-12")],),
      ),
    );
  }
}
