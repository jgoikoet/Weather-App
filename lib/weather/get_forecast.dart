
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:mobile_1/weather/weather_colums_creators/currently_colum_creator.dart';
import 'package:mobile_1/weather/weather_colums_creators/hours_column_creator.dart';
import 'package:mobile_1/weather/weather_colums_creators/weekly_column_creator.dart';

class GetForecast{

  final _dio = Dio();
  Column currentlyColum = Column();
  Column todayColumn = Column();
  Column weekColumn = Column();

  CurrentlyColumCreator currentlyColumnCreator = CurrentlyColumCreator();
  TodayColumnCreator todayColumnCreator =  TodayColumnCreator();
  WeeklyColumnCreator weeklyColumnCreator = WeeklyColumnCreator();

  List <dynamic> _locationsCoordinates = [];
  
  

  Future <void> getForecast(locationsCoordinates) async {
    _locationsCoordinates = locationsCoordinates;

    
    final Response currently = await _dio.get('https://api.open-meteo.com/v1/forecast?latitude=${locationsCoordinates[0]}&longitude=${locationsCoordinates[1]}&current=temperature_2m,precipitation,weather_code,cloud_cover,wind_speed_10m,wind_direction_10m,wind_gusts_10m&timezone=auto');
    final Response today = await _dio.get('https://api.open-meteo.com/v1/forecast?latitude=${locationsCoordinates[0]}&longitude=${locationsCoordinates[1]}&hourly=temperature_2m,precipitation,weather_code,cloud_cover_low,cloud_cover_mid,cloud_cover_high,wind_speed_10m,wind_speed_180m,wind_direction_10m,wind_direction_180m,wind_gusts_10m,temperature_180m&timezone=auto');
    final Response week = await _dio.get('https://api.open-meteo.com/v1/forecast?latitude=${locationsCoordinates[0]}&longitude=${locationsCoordinates[1]}&daily=weather_code,temperature_2m_max,temperature_2m_min,daylight_duration,precipitation_sum,wind_speed_10m_max,wind_gusts_10m_max,wind_direction_10m_dominant&timezone=auto');
    
    currentlyColum = currentlyColumnCreator.getCurrentlyColum(locationsCoordinates: _locationsCoordinates, data: currently.data);
    todayColumn = todayColumnCreator.getTodayColum(locationsCoordinates: _locationsCoordinates, data: today.data);
    weekColumn = weeklyColumnCreator.getWeekColum(locationsCoordinates: _locationsCoordinates, data: week.data);

  }

  Column getCurrentColum()=> currentlyColum;
  Column getTodayColumn()=> todayColumn;
  Column getWeekColumn()=> weekColumn;
 
}