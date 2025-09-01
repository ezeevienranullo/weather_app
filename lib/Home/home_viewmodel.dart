import 'package:stacked/stacked.dart';
import 'package:weather_api/services/weather_service.dart';
import 'package:weather_api/utility/def_response.dart';
import 'package:weather_api/Home/home_view.form.dart';

import '../app/app.locator.dart';

class HomeViewModel extends FormViewModel{
  final _weatherService = locator<WeatherService>();
  Map<String, dynamic> weatherData = {};
  String _cityName = 'london';
  String get cityName => _cityName;


  @override
  void setFormStatus() {
    //
  }

  init()async{
    fetchWeatherData();
  }

  fetchWeatherData()async{
    setBusy(true);
    DefResponse response = await _weatherService.getWeather(cityName);
    setBusy(false);

    if(response.success){
      weatherData = response.data;
      print('weatherData $weatherData');
      notifyListeners();
    }else{
      print(response.message);
    }
  }

  submit(String city)async{
    _cityName  = city;
    notifyListeners();
    print('_cityName $cityName');
    fetchWeatherData();
  }
}