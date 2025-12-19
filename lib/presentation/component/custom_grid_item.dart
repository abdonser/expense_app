import 'package:flutter/cupertino.dart';

class CustomGridItem extends StatelessWidget {
  IconData iconData;
  String text;
  Color color;

   CustomGridItem({super.key,required this.iconData,required this.text,required this.color});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(

        decoration: BoxDecoration(
          color: color.withOpacity(0.3),
          borderRadius: BorderRadius.circular(10)


        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(iconData,color: color,),
              Text(text,style: TextStyle(color: color),),

            ],



          ),
        ),
      ),
    );
  }
}
