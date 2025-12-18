import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  String text;
   AppText({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return  Text(text,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),

    );
  }
}
