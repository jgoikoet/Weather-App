import 'package:flutter/material.dart';


class ErrorInternetColumCreator{

  Column getInternetErrorColum(){

    late Color color1 = Colors.red;
    late double size1 = 15;


    Column internetError = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('The service connection is lost,', style: TextStyle(color: color1, fontSize: size1)),
        Text('check your internet connection', style: TextStyle(color: color1, fontSize: size1)),
        Text('or try again later.', style: TextStyle(color: color1, fontSize: size1))
      ],
    );

    return internetError;
  }

}