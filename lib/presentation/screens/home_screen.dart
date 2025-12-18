import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../../app/app_color.dart';
import '../component/custom _card.dart';
import '../component/custom_column.dart';
import '../component/custom_smart_expense.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomSmartExpense(),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              decoration: BoxDecoration(
                  color: const Color(0xFF0D1B2A),
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.folder_delete,
                          color: Colors.purple,
                        ),
                        Text("Total Balance")
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Text(
                      "2.209",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomColumn(
                          icon: Icons.download_outlined,
                          title: "Income",
                          value: "2000",
                          containerColor: Colors.green,
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        CustomColumn(
                          icon: Icons.upload_outlined,
                          title: "Expense",
                          value: "1000",
                          containerColor: Colors.red,
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  "Recent Transactions",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Text(
                  "See all",
                  style: TextStyle(color: Colors.purple),
                )
              ],
            ),
          ),
          SizedBox(
            height: 300,
            child: ListView(
              children: [
                CustomCard(
                  icon: const Icon(
                    Icons.food_bank_outlined,
                    color: AppColor.greenColor,
                  ),
                  title: "Grocery Shopping",
                  subTitle: "Food",
                  value: "-20",
                ),
                CustomCard(
                  icon:
                      const Icon(Icons.home_outlined, color: Colors.blueAccent),
                  title: "Rent Payment",
                  subTitle: "Housing",
                  value: "-4400",
                ),
                CustomCard(
                  icon: const Icon(
                    Icons.coffee,
                    color: Colors.orange,
                  ),
                  title: "Coffee",
                  subTitle: "Food",
                  value: "-5",
                ),
                CustomCard(
                  icon: const Icon(
                    Icons.food_bank_outlined,
                    color: AppColor.greenColor,
                  ),
                  title: "Grocery Shopping",
                  subTitle: "Food",
                  value: "-20",
                ),
              ],
            ),
          )
        ],
      ),

    );
  }
}
