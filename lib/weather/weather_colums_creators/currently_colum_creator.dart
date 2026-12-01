import 'package:flutter/material.dart';
import 'package:mobile_1/weather/weather_colums_creators/weather_codes.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CurrentlyColumCreator{

  List <dynamic>? locationsCoordinates;
  Map <String, dynamic>? data;

  Column getCurrentlyColum({required List <dynamic> locationsCoordinates, required Map <String, dynamic> data}){

    late Color color1 = Colors.blue; 
    late Color color2 = Colors.white;
    late Color color3 = Colors.orange;
    late double size1 = 25; // CITY
    late double size2 = 15; // REGION AND COUNTRY
    late double size3 = 35; // TEMPERATURE
    late double size4 = 17; // WEATHER CODE
    late double size5 = 10;
    late double size6 = 15;

    IconData windDirection = getWindDirection(data['current']['wind_direction_10m']);

    Column current = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          color: const Color.fromARGB(80, 0, 0, 0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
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
                    Text(locationsCoordinates[2]['country'], style: TextStyle(color: color2, fontSize: size2)),]),
              ],
            ),
          ),
        ),
        SizedBox(height: 30,),
        
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(50, 0, 0, 0),
            border: Border.all(
            color: color2,
            width: 1, 
            ),
          borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
            child: Text('${data['current']['temperature_2m']}ºC', style: TextStyle(color: color3, fontSize: size3)),
          )),
        
        SizedBox(height: 30,),

       IntrinsicWidth(
          child: Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(50, 0, 0, 0),
              border: Border.all(
              color: color2,
              width: 1, 
              ),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text('${getWeatherCode(data['current']['weather_code'])} ', style: TextStyle(color: color2, fontSize: size6)),
                      SvgPicture.asset(
                        'assets/icons/${getWeatherIcon(data['current']['weather_code'])}.svg',
                        width: 40.0,
                        height: 40.0,
                        colorFilter:  ColorFilter.mode(
                          Colors.blue,  BlendMode.srcIn)
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text('CLOUD COVER  ', style: TextStyle(color: color3, fontSize: size5)),
                      Text('  ${data['current']['cloud_cover']}%', style: TextStyle(color: color2, fontSize: size4)),
                    ],
                  ),
                  Row(
                    children: [
                      Text('PRECIPITATION  ', style: TextStyle(color: color3, fontSize: size5)),
                      Text('  ${data['current']['precipitation']} mm', style: TextStyle(color: color2, fontSize: size4)),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 30,),
        IntrinsicWidth(
            child: Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(50, 0, 0, 0),
                border: Border.all(
                color: color2, // Color del borde
                width: 1,         // Ancho del borde
                ),
                borderRadius: BorderRadius.circular(10.0), // Esquinas redondeadas (opcional)
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wind_power, color: Colors.white, size: 30),
                    SizedBox(height: 6),
                    Row(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('DIRECCTION  ', style: TextStyle(color: color3, fontSize: size5)),
                        Icon(windDirection, color: Colors.blue, size: 35),
                        Text(' ${data['current']['wind_direction_10m']}º', style: TextStyle(color: color2, fontSize: size4)),
                        
                      ],
                    ),  
                    Row(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('AVERAGE  '  , style: TextStyle(color: color3, fontSize: size5)),
                        Text('${data['current']['wind_speed_10m']} km/h', style: TextStyle(color: color2, fontSize: size4)),
                      ],
                    ),
                    Row(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('GUST  ', style: TextStyle(color: color3, fontSize: size5)),
                        Text('${data['current']['wind_gusts_10m']} km/h', style: TextStyle(color: color2, fontSize: size4)),
                      ],
                    ),
                      
                  ],
                ),
              ),
            ),
        )
      ],
    );

    return current;
  }

}