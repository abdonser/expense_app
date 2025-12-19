import 'package:flutter/material.dart';

import '../component/custom_pir_chart.dart';
import '../component/custom_smart_expense.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomSmartExpense(),
          CustomPieChart(),





        ],
      ),
    );
  }
}
