import 'package:flutter/material.dart';
import 'package:mobile_1/weather/weather_colums_creators/dinamyc_hours_creator.dart';

class GpsTodayColumnCreator{

  List <dynamic>? locationsCoordinates;
  Map <String, dynamic>? data;

  Column getTodayColum({required List <dynamic> locationsCoordinates, required Map <String, dynamic> data}){

    const Color color1 = Colors.blue;
    const double size1 = 17;


    Column today = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 5),
        Container(
          color: const Color.fromARGB(80, 0, 0, 0),
          child: Padding(
            padding: const EdgeInsets.all(3.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${locationsCoordinates[0]}  ${locationsCoordinates[1]}', style: TextStyle(color: color1, fontSize: size1,fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ),
        SizedBox(height: 10,),
        Hours(data: data,),
      ]
    );

    return today;
  }

}