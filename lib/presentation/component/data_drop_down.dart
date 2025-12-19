import 'package:flutter/material.dart';

class DataDropDown extends StatefulWidget {
  @override
  _dataDropDownState createState() => _dataDropDownState();
}

class _dataDropDownState extends State<DataDropDown> {
  String? selectedValue;

  final List<String> items = [
    "Day",
    "Month",
    "Year",
  ];

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        width: 150,
        child: DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: "Date",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          value: selectedValue,
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              selectedValue = value;
            });
          },
        ),
      ),
    );
  }
}
