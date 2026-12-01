
import 'package:mobile_1/gps/gps_data.dart';
import 'package:mobile_1/main.dart';
import 'package:mobile_1/weather/gps_get_forecast.dart';
import 'package:mobile_1/weather/weather_colums_creators/error_gps_column_creator.dart';
import 'package:mobile_1/weather/weather_colums_creators/error_internert_column_creator.dart';


class GpsGetInfo {

  GpsGetInfo({required this.homePage});

  MyHomePageState homePage;

  late bool internetOk;

  GpsGetForecast gpsGetForecast = GpsGetForecast();
  Map<String, dynamic> data = {};
  Map<String, dynamic> returnedData = {};

  List <double> coordinates = [];

  GpsData gpsData = GpsData();
  final GpsDisconnectedColumCreator gpsError = GpsDisconnectedColumCreator();
  final ErrorInternetColumCreator internetError = ErrorInternetColumCreator();


  Future <Map<String, dynamic>> getData() async {

    await gpsData.determinePosition();
    data = gpsData.getMap();
    return getText();

  }

  Future <Map<String, dynamic>> getText() async{
    
    if (data['gpsOk'] == true){
      returnedData['gpsOk'] = true;
      coordinates.add(data['latitude']);
      coordinates.add(data['longitude']);

      internetOk = await gpsGetForecast.getForecast(coordinates);
      if (internetOk == true){
        homePage.stateSetter(gpsGetForecast.getCurrentColum(), gpsGetForecast.getTodayColumn(), gpsGetForecast.getWeekColumn());
      }
      else {
        homePage.stateSetter(internetError.getInternetErrorColum(), internetError.getInternetErrorColum(), internetError.getInternetErrorColum());
      }
    }
    else {
      returnedData['gpsOk'] = false;
      homePage.stateSetter(gpsError.getGpsErrorColum(), gpsError.getGpsErrorColum(), gpsError.getGpsErrorColum());
    }
  
    return returnedData;
  }

}