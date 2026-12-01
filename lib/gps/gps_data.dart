

import 'package:geolocator/geolocator.dart';

class GpsData{

  Position? _position;

  Map<String, dynamic> data = {
    'gpsOk': false,
    'failureReason': 'unknow',
    'latitude': 0.0,
    'longitude': 0.0
  };
  
  Future<void> determinePosition() async {

    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      data['failureReason']= 'GPS disconnected';
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        data['failureReason']= 'Geolocation permission denied';
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      data['failureReason']= 'Geolocation permission denied';
      return;
    }

    _position = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );

    data['gpsOk'] = true;
    data['latitude'] = _position!.latitude;
    data['longitude'] = _position!.longitude;

  }

  Map<String, dynamic> getMap(){
    return data;
  }
}