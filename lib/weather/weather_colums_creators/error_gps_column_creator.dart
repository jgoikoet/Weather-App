import 'package:flutter/material.dart';

class GpsDisconnectedColumCreator{

  List <dynamic>? locationsCoordinates;
  Map <String, dynamic>? data;

  Column getGpsErrorColum(){

    late Color color1 = Colors.red;
    late double size1 = 15;


    Column gpsError = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Geolocation is not available,', style: TextStyle(color: color1, fontSize: size1)),
        Text('please enable it in your App settings.', style: TextStyle(color: color1, fontSize: size1)),
      ],
    );

    return gpsError;
  }

}