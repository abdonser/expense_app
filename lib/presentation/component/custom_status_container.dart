import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../app/app_color.dart';
import '../../app/app_text.dart';

class CustomStatusContainer extends StatelessWidget {
  const CustomStatusContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      width:MediaQuery.of(context).size.width,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color:Colors.red,
      ),
      child: Column(
        children: [
          Text("data"),
          AppText(text:"data"),
          Text("data"),
        ],





      ),


    );
  }
}
