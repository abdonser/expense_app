import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../app/app_color.dart';

class CustomSelectAdd extends StatelessWidget {
  String text;
  Function onTap;
  Color color;

   CustomSelectAdd({super.key,required this.text,required this.onTap,required this.color    });

  @override
  Widget build(BuildContext context) {
    return    Expanded(
      child: InkWell(
        onTap: (){
          onTap;
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color:color,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(child: Text(text)),
              )),
        ),
      ),
    );
  }
}
