import 'package:expense_app/app/app_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomExpenseBottom extends StatelessWidget {
  Function onTap;
   CustomExpenseBottom({super.key,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(top: 50),
      child: InkWell(
        onTap: (){
          onTap;
        },
        child:

      Container(
        width: MediaQuery.of(context).size.width,
        height: 50,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
                colors: [Colors.blueAccent, Colors.purple])),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(child: AppText(text: "Add Expense")),
        ),
      )),
    );
  }
}
