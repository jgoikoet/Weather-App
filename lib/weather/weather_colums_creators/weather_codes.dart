import 'package:flutter/material.dart';
import 'package:weather_icons/weather_icons.dart';

String getWeatherCode(int code){
  
  Map<int, String> codes = {
    0: 'Clear sky', 
    1: 'Mainly clear', 2: 'Partly cloudy',3: 'Overcast',
    45: 'Fog', 48: 'Rime fog',
    51: 'Light drizzle', 53: 'Moderate drizzle', 55: 'Dense drizzle',
    56: 'Light freezing drizzle', 57: 'Dense freezing drizzle',
    61: 'Slight rain', 63: 'Moderate rain', 65: 'Heavy rain',
    66: 'Light freezing Rain', 67: 'Heavy Freezing Rain',
    71: 'Slight snow', 73: 'Moderate Snow', 75: 'Heavy snow',
    77: 'Snow grains',
    80: 'Slight rain showers', 81: 'Moderate rain showers', 82: 'Violent rain showers',
    85: 'Slight snow showers ', 86: 'heavy snow showers ',
    95: 'Slight thunderstorm',
    96: 'Thunderstorm with slight hail', 99: 'Thunderstorm with heavy hail'
  };

  return codes[code] ?? 'Unknown weather code';

}

String getWeatherIcon (int code){
  if (code == 0) { return 'sunny';}
  else if (code == 1) { return 'sunny_partly';}
  else if (code == 2) { return 'cloudy_partly';}
  else if (code == 3) { return 'clouds_two';}
  else if (code == 45) { return 'fog_partly';}
  else if (code == 48) { return 'fog';}
  else if (code == 51 || code == 53) { return 'rain_sprinkle_partly';}
  else if (code == 55) { return 'rain_sprinkle';}
  else if (code == 56 || code == 66) { return 'rain_sleet_partly';}
  else if (code == 57 || code == 67) { return 'rain_sleet';}
  else if (code == 61) { return 'rain_partly_2';}
  else if (code == 63) { return 'rain_partly';}
  else if (code == 65) { return 'rain';}
  else if (code == 71|| code == 73 || code == 77 || code == 85) { return 'snow_partly';}
  else if (code == 75 || code == 86) { return 'snow';}
  else if (code == 80 || code == 81) { return 'rain_showers_partly';}
  else if (code == 82) { return 'rain_shower';}
  else if (code == 95) { return 'thunderstorm_partly';}
  else if (code == 96) { return 'thunderstorm_shower_partly';}
  else if (code == 99) { return 'thunderstorm_shower';}
  else { return 'alien';}
  
}

IconData getWindDirection(direcction){ 

  if (direcction > 337 || direcction < 22) {return WeatherIcons.wind_deg_180;}
  else if (direcction > 22.5 && direcction < 67.5) { return WeatherIcons.wind_deg_225;}
  else if (direcction > 67.5 && direcction < 112.5) { return WeatherIcons.wind_deg_270;}
  else if (direcction >112.5 && direcction < 157.5) { return WeatherIcons.wind_deg_315;}
  else if (direcction > 157.5 && direcction < 202.5) { return WeatherIcons.wind_deg_0;}
  else if (direcction > 202.5 && direcction < 247.5) { return WeatherIcons.wind_deg_45;}
  else if (direcction > 247.5 && direcction < 292.5) { return WeatherIcons.wind_deg_90;}
  else if (direcction > 292.5 && direcction < 337.5) { return WeatherIcons.wind_deg_135;}
  else {return WeatherIcons.wind_deg_0;}

}