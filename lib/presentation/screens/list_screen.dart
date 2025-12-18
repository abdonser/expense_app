import 'package:expense_app/app/app_color.dart';
import 'package:expense_app/app/app_text.dart';
import 'package:expense_app/presentation/component/custom%20_card.dart';
import 'package:expense_app/presentation/component/list_bottom.dart';
import 'package:flutter/material.dart';

import '../component/custom_smart_expense.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomSmartExpense(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppText(text: "All Transactions"),
          ),
          Row(
            children: [
              ListBottom(text: 'All', onTap: () {}),
              ListBottom(text: 'Income', onTap: () {}),
              ListBottom(text: 'Expense', onTap: () {}),
            ],

          ),
          SizedBox(
            height: MediaQuery.of(context).size.height*0.6,
            child: ListView.separated(itemBuilder:(contextBuilder, context){
              return CustomCard(icon: Icon(Icons.food_bank_outlined,color: Colors.greenAccent,), title: "food", subTitle: "income", value: "+20") ;
            },
              itemCount: 10, separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: 5,);
              },



            ),
          )
        ],
      ),
    );
  }
}
