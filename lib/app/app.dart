import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import '../Home/home_view.dart';
import '../services/weather_service.dart';
@StackedApp(
  routes:[
    MaterialRoute(page: HomeView)
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: WeatherService),
  ]
)
class App{}