import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../app/app_color.dart';

class CustomTextField extends StatelessWidget {
  String text;
   CustomTextField({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        maxLines: 7,
        minLines: 4,
        decoration: InputDecoration(
          hintText: text,
          hintStyle: TextStyle(color: Colors.white, fontSize: 10),
          border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColor.mainColor, width: 2.0),
              borderRadius: BorderRadius.circular(8.0)),
          // When not focused
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.mainColor, width: 2.0),
            borderRadius: BorderRadius.circular(8.0),
          ),
          // When focused
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.mainColor, width: 2.0),
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ),
    );
  }
}
