import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomColumn extends StatelessWidget {
  IconData icon;
  String title;
  String value;
  Color containerColor;

  CustomColumn({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width:MediaQuery.of(context).size.width*0.4,
        height: 100,
        decoration: BoxDecoration(
            color: containerColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      color: containerColor,
                    ),
                    Text(title)
                  ],
                ),
                Text(
                  value,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: containerColor),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
