
import 'package:dio/dio.dart';

class Getlocations {

  final _dio = Dio();

  List<Map <String, dynamic>> locations = [];
  
  Future<bool> setAnswer({required String text}) async {

    Response response;
    try {
      response = await _dio.get('https://geocoding-api.open-meteo.com/v1/search?name=$text&count=6');
    } catch (e){
      return false;
    }
    
    if (response.statusCode != 200){
      return false;
    }

    if (response.data['results'] != null){
      locations.clear();
      for (var results in response.data['results']){
        final Map <String, dynamic> location = {};
        if (results['name']!= null){
          location['name'] = results['name'];
        }
        if (results['admin1']!= null){
          location['admin1'] = results['admin1'];
        }
        if (results['country']!= null){
          location['country'] = results['country'];
        }
        if (results['latitude']!= null){
          location['latitude'] = results['latitude'];
        }
        if (results['longitude']!= null){
          location['longitude'] = results['longitude'];
        }
        locations.add(location);
        if (locations.length == 6){ break; }
      }
    }  
    return true;
  }

  Future<List<Map <String, dynamic>>> getAnswer({required String text}) async {
    locations.clear();

    bool connectionOk;
    final Map <String, dynamic> conectionError = {'connectionError': true};

    connectionOk =  await setAnswer(text: text);

    if (connectionOk == false){
      locations.add(conectionError);
    }

    return locations;
  }
}