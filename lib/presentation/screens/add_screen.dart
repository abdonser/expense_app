import 'package:expense_app/presentation/component/custom_text_field.dart';
import 'package:flutter/material.dart';

import '../component/custom_expense_bottom.dart';
import '../component/custom_grid_item.dart';
import '../component/custom_smart_expense.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomSmartExpense(),
          CustomTextField(text: "amount \n 0.00"),




          Container(
            height: 250,
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
                childAspectRatio: 1,
              ),
              children: [
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),
                CustomGridItem(iconData: Icons.food_bank_outlined, text: 'food', color: Colors.green,),

              ],
            ),
          ),
          CustomTextField(text: "Description"),
          CustomExpenseBottom(onTap: (){},),

        ],
      ),
    );
  }
}
