
import 'package:flutter/material.dart';
import 'package:mobile_1/main.dart';
import 'package:mobile_1/app_bar/my_gps_button.dart';
import 'package:mobile_1/app_bar/my_text_field.dart';


class MyAppBar extends StatelessWidget{

  MyAppBar({super.key, required this.homeState})
  : myTextfield = MyTextField(homeState: homeState);

  final MyTextField myTextfield;
  final MyHomePageState homeState;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        //mainAxisAlignment: MainAxisAlignment.start,
        children: [
            myTextfield,
            SizedBox(
              width: 20,
              child: Center(
                child: Container(
                  width: 2,
                  height: 40,
                  color: Colors.white,
                ),
              ),
            ),
            MyGpsButton(homeState: homeState,)
        ]
      ),
    );
  }
}