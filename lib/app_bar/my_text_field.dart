import 'package:flutter/material.dart';
import 'package:mobile_1/locations/get_locations.dart';
import 'package:mobile_1/locations/locations_list_builder.dart';

import 'package:mobile_1/main.dart';
import 'package:mobile_1/weather/get_forecast.dart';
import 'package:mobile_1/weather/weather_colums_creators/error_internert_column_creator.dart';
import 'package:mobile_1/weather/weather_colums_creators/error_location_column_creator.dart';



class MyTextField extends StatefulWidget {

  const MyTextField({super.key, required this.homeState});
  final MyHomePageState homeState;

  @override
  State<MyTextField>  createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  

  TextEditingController _autoCompleteController = TextEditingController();
  final Getlocations getLocation = Getlocations();
  final LocationsList locationsList = LocationsList();
  final GetForecast _getForecast = GetForecast();
  final ErrorLocationColumCreator errorLocation = ErrorLocationColumCreator();
  final ErrorInternetColumCreator internetError = ErrorInternetColumCreator();

  bool optionSelected = false;
  String text = '';
  List <Map <String, dynamic>>locations = [];
  Map <String, dynamic>locationsCoordinates = {};
  List <String>locationsString = [];
  Map <String, dynamic> cityBold = {};

  Future<void> getLocations(String texto) async{
    
    if (texto.length > 1){
        locations = await getLocation.getAnswer(text: texto);
        if (locations.isEmpty == true){
          widget.homeState.stateSetter(errorLocation.getLocationErrorColum(), errorLocation.getLocationErrorColum(), errorLocation.getLocationErrorColum());
          locationsString.clear();
          return;
        } else if(locations.length == 1 && locations[0]['connectionError'] == true){
          widget.homeState.stateSetter(internetError.getInternetErrorColum(), internetError.getInternetErrorColum(), internetError.getInternetErrorColum());
          locationsString.clear();
          return;
        }
        locationsList.setMap(locations);
        locationsString = locationsList.getString();
        locationsCoordinates = locationsList.getlocationsCoordinates();
        cityBold = locationsList.getCityBold();
        setState(() {});
    } else {
      locationsString.clear();
    } 
  }

  @override
  void dispose() {
    // free controler when widget is destroyed
    _autoCompleteController.dispose();
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
    child:
      Autocomplete<String>(
        optionsMaxHeight: 500,
        optionsBuilder: (TextEditingValue textEditingValue) async {
          await Future.delayed(Duration(milliseconds: 10));
          if (optionSelected == true){
            optionSelected = false;
          } else {
            await getLocations(textEditingValue.text);
          }
          return locationsString;
        },
        displayStringForOption: (String option) => option,
        optionsViewBuilder: (context, onSelected, options){
          return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4.0,
                  child: ListView(
                    shrinkWrap: true,
                    children: options.map((String option) {
                      return ListTile(
                        leading: Icon(Icons.location_city, color: Colors.blue),
                        title: Text(cityBold[option][0], style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(cityBold[option][1]),
                        shape: RoundedRectangleBorder( // Esta propiedad añade un borde
                          side: BorderSide(color: const Color.fromARGB(255, 202, 191, 191), width: 0.3), // Color y grosor del borde
                          borderRadius: BorderRadius.circular(4), // Bordes redondeados opcionales
                        ),
                        onTap: () {
                          onSelected(option);
                        },
                      );
                    }).toList(),
                  ),
                ),
              );
        },
        onSelected: (String selection) async {
          optionSelected = true;
          FocusScope.of(context).unfocus();
          await _getForecast.getForecast(locationsCoordinates[selection]);
          widget.homeState.stateSetter(_getForecast.getCurrentColum(), _getForecast.getTodayColumn(), _getForecast.getWeekColumn());
          _autoCompleteController.clear();
          setState(() {});
        },
        fieldViewBuilder:(BuildContext context, TextEditingController fieldController, FocusNode focusNode, VoidCallback onFieldSubmitted){
        
          _autoCompleteController = fieldController;
          return TextField(
            controller: _autoCompleteController,
            focusNode: focusNode,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search, color: Colors.white, ),
              hintText: "Search location...",
              hintStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.normal),
              filled: true, // text background
              fillColor: const Color.fromARGB(255, 13, 13, 14),
             ),
             style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            onSubmitted: (finalText) async {
              if (locationsCoordinates.isEmpty == false && locationsString.isNotEmpty == true){
                await _getForecast.getForecast(locationsCoordinates.values.first);
                locationsCoordinates.clear();
                widget.homeState.stateSetter(_getForecast.getCurrentColum(), _getForecast.getTodayColumn(), _getForecast.getWeekColumn());
              }
              else{
                widget.homeState.stateSetter(errorLocation.getLocationErrorColum(), errorLocation.getLocationErrorColum(), errorLocation.getLocationErrorColum());
              }
              setState(() {_autoCompleteController.clear();});
            },
          );
        }
      )
    );
  }
}

