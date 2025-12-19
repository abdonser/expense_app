import 'package:expense_app/app/app_color.dart';
import 'package:expense_app/app/app_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class CustomPieChart extends StatelessWidget {
  const CustomPieChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height:300,
        width: MediaQuery.of(context).size.width,
        decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColor.mainColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText(text: "Spending Expense"),
            SizedBox(height: 10,),
            const PieChart(
              chartRadius: 200,
              dataMap: {"Food": 200, "Coffee": 300, "Water": 200, "Play": 150,'tarvile':200},
              animationDuration: Duration(milliseconds: 2000),
              chartType: ChartType.ring,
              colorList: [
                Colors.greenAccent,
                Colors.orange,
                Colors.blue,
                Colors.amberAccent,
                Colors.red,
              ],
              chartValuesOptions: ChartValuesOptions(
                showChartValuesInPercentage: false,
                showChartValueBackground: false,
                showChartValues: false,
                showChartValuesOutside: false,
                chartValueStyle: TextStyle(color: Colors.white),
              ),
              legendOptions: LegendOptions(
                showLegends: false,
                legendTextStyle: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
