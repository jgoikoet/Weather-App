import 'package:flutter/material.dart';

class ErrorLocationColumCreator{

  List <dynamic>? locationsCoordinates;
  Map <String, dynamic>? data;

  Column getLocationErrorColum(){

    late Color color1 = Colors.red;
    late double size1 = 15;


    Column gpsError = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Could not find any result for the', style: TextStyle(color: color1, fontSize: size1)),
        Text('supplied address or coordinates.', style: TextStyle(color: color1, fontSize: size1)),
      ],
    );

    return gpsError;
  }

}