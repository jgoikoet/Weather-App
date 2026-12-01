import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_1/weather/weather_colums_creators/weather_codes.dart';
import 'package:weather_icons/weather_icons.dart';

class HourlyInfo {


  final Color color1 = Colors.blue; 
  final Color color2 = Colors.white;
  final Color color3 = Colors.orange;
  final double size1 = 25;
  final double size2 = 10;
  final double size3 = 12;


  final Map <String, dynamic> data;

  late List <dynamic> weatherCode;
  late List <dynamic> precipitation;

  late List <dynamic> temperature2m;
  late List <dynamic> temperature180m;

  late List <dynamic> cloudCoverHigh;
  late List <dynamic> cloudCoverMid;
  late List <dynamic> cloudCoverLow;

  late List <dynamic> windSpeed10m;
  late List <dynamic> windGust10m;
  late List <dynamic> windSpeed180m;
  late List <dynamic> windDirection10m;
  late List <dynamic> windDirection180m;

  late int start;

  HourlyInfo ({required this.data}){

    weatherCode = data ['hourly']['weather_code'];
    precipitation = data ['hourly']['precipitation'];

    temperature2m = data ['hourly']['temperature_2m'];
    temperature180m = data ['hourly']['temperature_180m'];

    cloudCoverHigh = data ['hourly']['cloud_cover_high'];
    cloudCoverMid = data ['hourly']['cloud_cover_mid'];
    cloudCoverLow = data ['hourly']['cloud_cover_low'];

    windSpeed10m = data ['hourly']['wind_speed_10m'];
    windGust10m = data ['hourly']['wind_gusts_10m'];
    windSpeed180m = data ['hourly']['wind_speed_180m'];
    windDirection10m = data ['hourly']['wind_direction_10m'];
    windDirection180m = data ['hourly']['wind_direction_180m'];
  }

  setDay(day){
    if (day == 'TODAY') { start = 0; }
    else if (day == 'TOMORROW') { start = 24; }
    else if(day == 'DAY AFTER TOMORROW') { start = 48; }
  }

  Container getInfo(day){

    setDay(day);
    ScrollController scrollController = ScrollController();

    return Container(
      //height: 220,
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
                    for (int i = 0; i < 25; i++)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 5,),
                            Row(
                              children: [
                                Text(i < 10 ? ' 0$i:00h' : ' $i:00h',
                                style: TextStyle(color: color2, fontSize: size3, fontWeight:FontWeight.bold)),
                                SvgPicture.asset(
                                  'assets/icons/${getWeatherIcon(weatherCode[start])}.svg',
                                  width: 30.0,
                                  height: 30.0,
                                  colorFilter: ColorFilter.mode(Colors.blue, BlendMode.srcIn)
                                ),
                                Text('${precipitation[start]} mm', style: TextStyle(color: color2, fontSize: size3))
                              ],
                            ),
                            Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 0),
                                child: Column(                                 
                                  children: [
                                    Row(
                                      children: [
                                        Icon(WeatherIcons.thermometer, color: color1, size: 12),
                                        Text('2m ',style: TextStyle(color: color2, fontSize: size2)),
                                        Text('${temperature2m[start]}ºC',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                        
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(WeatherIcons.thermometer, color: color1, size: 12),
                                        Text('180m ',style: TextStyle(color: color2, fontSize: size2)),
                                        Text('${temperature180m[start]}ºC',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            
                            SizedBox(height: 1),
                            Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 0),
                                child: Column(                                 
                                  children: [                                    
                                    Row(
                                      children: [
                                        Icon(WeatherIcons.cloud, color: color1, size: 12),
                                        Text(' '),
                                        Text(' high ',style: TextStyle(color: color2, fontSize: size2)),
                                        Text('${cloudCoverHigh[start]}%',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                        
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(WeatherIcons.cloud, color: color1, size: 12),
                                        Text(' '),
                                        Text(' med ',style: TextStyle(color: color2, fontSize: size2)),
                                        Text('${cloudCoverMid[start]}%',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                        
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(WeatherIcons.cloud, color: color1, size: 12),
                                        Text(' '),
                                        Text(' low ',style: TextStyle(color: color2, fontSize: size2)),
                                        Text('${cloudCoverLow[start]}%',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                        
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                          
                            SizedBox(height: 1),
                             Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 0),
                                child: Column(                                
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.wind_power, color: Colors.blue, size: 15),
                                        Text('10m ',style: TextStyle(color: color2, fontSize: size2)),
                                        Text('${windSpeed10m[start]}/',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                        Text('${windGust10m[start]} km/h',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                        Icon (getWindDirection(windDirection10m[start]), color: Colors.blue, size: 23)
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.wind_power, color: Colors.blue, size: 15),
                                        Text('180m ',style: TextStyle(color: color2, fontSize: size2)),
                                        Text('${windSpeed180m[start]} km/h',
                                            style: TextStyle(color: color3, fontSize: size3)),
                                        Icon (getWindDirection(windDirection180m[start++]), color: Colors.blue, size: 23)
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            SizedBox(height: 7,)
                          ],
                        ),
                      )
                  ],
                ),
              ),
            ),

    );

  }





}