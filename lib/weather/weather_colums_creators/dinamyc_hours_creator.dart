import 'package:flutter/material.dart';
import 'package:mobile_1/graphics_info/dinamic_hours_info_creator.dart';
import 'package:mobile_1/graphics_info/today_graphic.dart';
import 'package:mobile_1/weather/buttons/outlined_button.dart';


class Hours extends StatefulWidget {
  const Hours({super.key, this.data});
  final Map <String, dynamic>? data;

  @override
  State<Hours> createState() => HoursState();
}

class HoursState extends State<Hours> {

  OutlinedButtonCreator? button;
  
  final Color noSelected = Colors.grey;
  final Color selected = Colors.orange;

  HoursState() {
    button = OutlinedButtonCreator(state: this);
  }

  late Color today = selected;
  late Color tomorrow = noSelected;
  late Color dayAfter = noSelected;
  late String chart = 'TODAY';

  void refresh(String text){
      if (text == 'TODAY') {
        today = selected;
        tomorrow = noSelected;
        dayAfter = noSelected;
        chart = text;
      }
      else if (text == 'TOMORROW') {
        today = noSelected;
        tomorrow = selected;
        dayAfter = noSelected;
        chart = text;
      }
      else if (text == 'DAY AFTER TOMORROW') {
        today = noSelected;
        tomorrow = noSelected;
        dayAfter = selected;
        chart = text;
      }
      
      setState(() {});
    }

  @override
  Widget build(BuildContext context) {

    TodayGraphic graphic = TodayGraphic(allTemperatures: widget.data!['hourly']['temperature_2m']);
    HourlyInfo info = HourlyInfo(data: widget.data!);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [ 
            SizedBox(width: 3),
            button!.getButton(today, today, 'TODAY'),
            SizedBox(width: 3),
            button!.getButton(tomorrow, tomorrow, 'TOMORROW'),
            SizedBox(width: 3),
            button!.getButton(dayAfter, dayAfter, 'DAY AFTER TOMORROW'),
          ],
        ),
        graphic.getChart(chart),
        info.getInfo(chart),
      ],

    );
  }
}

