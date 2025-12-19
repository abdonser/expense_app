import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../app/app_color.dart';
import '../../app/app_text.dart';

class CustomStatusContainer extends StatelessWidget {
  const CustomStatusContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width:MediaQuery.of(context).size.width,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color:Colors.red,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Total Spending"),
              AppText(text:"\$2,291"),
              Text("+12% from last month"),
            ],





          ),
        ),


      ),
    );
  }
}
