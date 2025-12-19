import 'package:expense_app/app/app_color.dart';
import 'package:expense_app/app/app_text.dart';
import 'package:expense_app/presentation/component/custom_text_field.dart';
import 'package:flutter/material.dart';

import '../component/custom_expense_bottom.dart';
import '../component/custom_grid_item.dart';
import '../component/custom_select_add.dart';
import '../component/custom_smart_expense.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          CustomSmartExpense(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppText(text: "All Transactions"),
          ),
          Row(
            children: [
              CustomSelectAdd(
                text: "Expense",
                onTap: () {},
                color: Colors.purple,
              ),
              CustomSelectAdd(
                text: "Income",
                onTap: () {},
                color: AppColor.mainColor,
              ),
            ],
          ),
          CustomTextField(text: "amount \n 0.00"),

          Container(
            height: 250,

            child: GridView(
              physics: ScrollPhysics(),

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 5,
                crossAxisSpacing: 5,
                childAspectRatio: 1,
              ),
              children: [
                CustomGridItem(
                  iconData: Icons.food_bank_outlined,
                  text: 'food',
                  color: Colors.green,
                ),
                CustomGridItem(
                  iconData: Icons.coffee,
                  text: 'coffee',
                  color: Colors.orange,
                ),
                CustomGridItem(
                  iconData: Icons.directions_car,
                  text: 'travail',
                  color: Colors.grey,
                ),
                CustomGridItem(
                  iconData: Icons.water_drop_outlined,
                  text: 'water',
                  color: Colors.blueAccent,
                ),
                CustomGridItem(
                  iconData: Icons.gamepad,
                  text: 'gaming',
                  color: Colors.yellow,
                ),
                CustomGridItem(
                  iconData: Icons.face,
                  text: 'friends',
                  color: Colors.white,
                ),
                CustomGridItem(
                  iconData: Icons.food_bank_outlined,
                  text: 'food',
                  color: Colors.redAccent,
                ),
                CustomGridItem(
                  iconData: Icons.food_bank_outlined,
                  text: 'food',
                  color: Colors.pink,
                ),
              ],
            ),
          ),
          CustomTextField(text: "Description"),
          CustomExpenseBottom(onTap: () {}),
        ],
      ),
    );
  }
}
