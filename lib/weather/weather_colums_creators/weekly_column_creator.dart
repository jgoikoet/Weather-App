
import 'package:flutter/material.dart';
import 'package:mobile_1/weather/weather_colums_creators/weather_codes.dart';
import 'package:mobile_1/graphics_info/week_graphic.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weather_icons/weather_icons.dart';

class WeeklyColumnCreator{

  List <dynamic>? locationsCoordinates;
  Map <String, dynamic>? data;

  Column getWeekColum({required List <dynamic> locationsCoordinates, required Map <String, dynamic> data}){

    const Color color1 = Colors.white;
    const Color color2 = Colors.blue;
    const Color color3 = Colors.red;
    const Color color4 = Colors.orange;
    const double size2 = 12;
    const double size3 = 15;
    const double size4 = 10;
    const double size5 = 25;

    List<String> parsedDates;

    WeekGraphic graphic = WeekGraphic(minTemperatures: data['daily']['temperature_2m_min'], 
    maxTemperatures: data['daily']['temperature_2m_max'], dates: data['daily']['time']);

    parsedDates = graphic.getParsedDates();

    ScrollController scrollController = ScrollController();


    Column current = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          color: const Color.fromARGB(80, 0, 0, 0),
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child: Column(
              children: [
                Text(locationsCoordinates[2]['name'], style: TextStyle(color: color2, fontSize: size5)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (locationsCoordinates[2]['admin1'].isEmpty == false)
                      Text(locationsCoordinates[2]['admin1'], style: TextStyle(color: color1, fontSize: size3)),
                    if (locationsCoordinates[2]['admin1'].isEmpty == false && locationsCoordinates[2]['country'].isEmpty == false)
                      Text(', ', style: TextStyle(color: color1, fontSize: size3)),
                    if (locationsCoordinates[2]['country'].isEmpty == false)
                      Text(locationsCoordinates[2]['country'], style: TextStyle(color: color1, fontSize: size3)),
                    ]
                  ),
              ],
            ),
          )
        ), 
        SizedBox(height: 10,),
        graphic.getChart(),

        SizedBox(height: 20,),

        Container(
          //height: 120,
          color: const Color.fromARGB(30, 0, 0, 0),
          child: RawScrollbar(
              controller: scrollController,
              thumbVisibility: true,
              thickness: 6.0,
              radius: const Radius.circular(10),
              thumbColor: Colors.blue,
              trackVisibility: true,
              trackColor: const Color.fromARGB(100, 141, 197, 234),
              trackRadius: const Radius.circular(10),
              scrollbarOrientation: ScrollbarOrientation.top,
              child: SingleChildScrollView(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0; i < 7; i++)
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 10),
                            Text(parsedDates[i],
                                style: TextStyle(color: color1, fontSize: size2)),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/${getWeatherIcon(data['daily']['weather_code'][i])}.svg',
                                  width: 30.0,
                                  height: 30.0,
                                  colorFilter: ColorFilter.mode(Colors.blue, BlendMode.srcIn)
                                ),
                                Icon(WeatherIcons.raindrops, color: const Color.fromARGB(255, 138, 195, 241), size: 22),
                                Text('${data['daily']['precipitation_sum'][i]} mm',
                                    style: TextStyle(color: color1, fontSize: size2)),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(WeatherIcons.thermometer, color: color3, size: 12),
                                Text(' ${data['daily']['temperature_2m_max'][i]}ºC',
                                    style: TextStyle(color: color4, fontSize: size3)),
                                Text(' max', style: TextStyle(color: color3, fontSize: size4))
                              ],
                            ),
                            Row(
                              children: [
                                Icon(WeatherIcons.thermometer, color: color2, size: 12),
                                Text(' ${data['daily']['temperature_2m_min'][i]}ºC',
                                    style: TextStyle(color: color4, fontSize: size3)),
                                Text(' min', style: TextStyle(color: color2, fontSize: size4))
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.wind_power, color: color1, size: 18),
                                Text(' ${data['daily']['wind_speed_10m_max'][i]}/',
                                    style: TextStyle(color: color4, fontSize: size2)),
                                Text('${data['daily']['wind_gusts_10m_max'][i]} km/h ',
                                    style: TextStyle(color: color4, fontSize: size2)),
                                 Icon (getWindDirection(data['daily']['wind_direction_10m_dominant'][i]), color: Colors.blue, size: 23)
                              ],
                            ),
                            Row(
                              children: [
                        
                                Text('DAYLIGHT ',
                                    style: TextStyle(color: color1, fontSize: size2)),
                                Text('${(data['daily']['daylight_duration'][i] / 3600).toStringAsFixed(1)} hours ',
                                    style: TextStyle(color: color4, fontSize: size2)),
                                 
                              ],
                            ),
                            SizedBox(height: 6,)
                          ],
                        ),
                      )
                  ],
                ),
              ),
            ),
        ),
      ],
    );

    return current;
  }

}