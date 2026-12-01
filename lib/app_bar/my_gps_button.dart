import 'package:flutter/material.dart';
import 'package:mobile_1/main.dart';

class MyGpsButton extends StatelessWidget{
  const MyGpsButton ({super.key, required this.homeState});
  
  final MyHomePageState homeState;


  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.location_on, color: Colors.orange, size: 35 ,),
      color: Colors.red,
      iconSize: 35.0,
      onPressed: () { homeState.gpsGetInfo(); },
  );
    }
}