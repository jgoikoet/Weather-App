
class LocationsList {

  List <Map <String, dynamic>>locationsMaps = [];
  List <String> locationsString = [];
  Map <String, dynamic> locationsCoordinates = {};
  Map <String, dynamic> cityBold = {};

  void setMap(List <Map <String, dynamic>> map){
    
    if (map.isEmpty == false){
      locationsString.clear();
      locationsCoordinates.clear();
      locationsMaps = map;
    } 
  }

  List<String> getString(){

    locationsString.clear();
    cityBold.clear();

    for (var loc in locationsMaps){

      String location = '';
      String name = '';
      String admin1 = '';
      String country = '';
      String title = '';
      String subtitle = '';
  

      if(loc['name'] != null){
        name = loc['name'];
        location += '${loc['name']}, ';
        title = name;
      }
      if(loc['admin1'] != null){
        admin1 = loc['admin1'];
        location += '${loc['admin1']}, ';
        subtitle = '${loc['admin1']}, ';
      }
      if(loc['country'] != null){
        country = loc['country'];
        location += '${loc['country']}';
        subtitle += country;
      }
      locationsString.add(location);

      cityBold[location] = [title, subtitle];
      
      locationsCoordinates[location] = [loc['latitude'], loc['longitude'],{'name': name, 'admin1': admin1, 'country': country}];
    }

    return locationsString;
  }

  Map <String, dynamic> getlocationsCoordinates() => locationsCoordinates;

  Map <String, dynamic> getCityBold() => cityBold;
}