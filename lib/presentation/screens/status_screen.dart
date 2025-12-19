import 'package:expense_app/app/app_text.dart';
import 'package:flutter/material.dart';

import '../component/custom_pir_chart.dart';
import '../component/custom_smart_expense.dart';
import '../component/custom_status_container.dart';
import '../component/data_drop_down.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Column(
        children: [

          CustomSmartExpense(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(children: [AppText(text: "Statistic"),Spacer(),DataDropDown(),],),
          ),

          CustomStatusContainer(),
          CustomPieChart(),





        ],
      ),
    );
  }
}
