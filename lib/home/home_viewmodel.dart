import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:weather_api/services/weather_service.dart';
import 'package:weather_api/utility/def_response.dart';
import 'package:weather_api/Home/home_view.form.dart';

import '../app/app.locator.dart';
import '../widgits/dialog_alert.dart';

class HomeViewModel extends FormViewModel{
  final _weatherService = locator<WeatherService>();
  Map<String, dynamic> weatherData = {};
  String _cityName = 'london';
  String get cityName => _cityName;
  GlobalKey homeKey = GlobalKey();

  @override
  void setFormStatus() {
    //
  }

  init(BuildContext context)async{
    fetchWeatherData(context);
  }

  fetchWeatherData(BuildContext context)async{
    setBusy(true);
    DefResponse response = await _weatherService.getWeather(cityName);
    setBusy(false);

    if(response.success){
      weatherData = response.data;
      print('weatherData $weatherData');
      notifyListeners();
    }else{
      print(response.message);
      displayMsg(context, response.message);
    }
  }

  submit(String city, BuildContext context)async{
    _cityName  = city;
    notifyListeners();
    fetchWeatherData(context);
  }

  Icon getWeatherIcon(String weatherMain) {
    switch (weatherMain) {
      case 'Clouds':
        return const Icon(Icons.cloud, size: 150,);
      case 'Snow':
        return const Icon(Icons.ac_unit, size: 150,);
      case 'Rain':
        return const Icon(Icons.umbrella, size: 150,);
      case 'Sun':
        return const Icon(Icons.wb_sunny, size: 150,);
      default:
        return const Icon(Icons.cloud_queue, size: 150,);
    }
  }


  void displayMsg(context, errorMessage) async {
    DialogAlert().alert(
      context,
      title: 'error ocurred',
      body: errorMessage!,
      buttonTitle: 'Okay',
    );
  }
}