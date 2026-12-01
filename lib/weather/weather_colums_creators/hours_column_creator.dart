import 'package:flutter/material.dart';
import 'package:mobile_1/weather/weather_colums_creators/dinamyc_hours_creator.dart';

class TodayColumnCreator{

  List <dynamic>? locationsCoordinates;
  Map <String, dynamic>? data;

  Column getTodayColum({required List <dynamic> locationsCoordinates, required Map <String, dynamic> data}){

    late Color color1 = Colors.blue; 
    late Color color2 = Colors.white;
    const double size1 = 25;
    const double size2 = 15;

    Column today = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 10,),

        Container(
          color: const Color.fromARGB(80, 0, 0, 0),
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child: Column(
              children: [
                Text(locationsCoordinates[2]['name'], style: TextStyle(color: color1, fontSize: size1)),       
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (locationsCoordinates[2]['admin1'].isEmpty == false)
                    Text(locationsCoordinates[2]['admin1'], style: TextStyle(color: color2, fontSize: size2)),
                    if (locationsCoordinates[2]['admin1'].isEmpty == false && locationsCoordinates[2]['country'].isEmpty == false)
                    Text(', ', style: TextStyle(color: color2, fontSize: size2)),
                    if (locationsCoordinates[2]['country'].isEmpty == false)
                    Text(locationsCoordinates[2]['country'], style: TextStyle(color: color2, fontSize: size2)),
                    ]
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10,),
        Hours(data: data),
      ]
    );
    return today;
  }

}