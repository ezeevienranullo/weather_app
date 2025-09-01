import 'dart:convert';

import 'package:stacked/stacked.dart';
import 'package:http/http.dart' as http;
import 'package:weather_api/utility/def_response.dart';

import '../utility/app_strings.dart';
import '../utility/weather_key.dart';

class WeatherService with ListenableServiceMixin{
  WeatherService(){
    listenToReactiveValues([]);
  }
  
  Future? getWeather(String cityName)async{
    try{
      String weatherUrl = 'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$WEATHER_APPID';
      final response = await http.get(
        Uri.parse(weatherUrl)
      );
      if(response.statusCode == 200){
        final data = jsonDecode(response.body);
        return DefResponse(success: true, data:  data);
      }else{
        return DefResponse(success: false, data:  str_something_went_wrong);
      }
    }catch(e){
      return DefResponse(success: false, data: e.toString());
    }
  }
}