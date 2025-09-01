import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:weather_api/Home/home_view.form.dart';
import 'package:weather_api/Home/home_viewmodel.dart';

import '../utility/app_strings.dart';

@FormView(fields: [
  FormTextField(name: 'city')
])

class HomeView extends StatelessWidget with $HomeView{
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeViewModel>.reactive(
      viewModelBuilder: () => HomeViewModel(),
      onViewModelReady: (viewModel){
        viewModel.init();
      },
      builder: (context, viewModel, child){
       return RefreshIndicator(
         onRefresh:()=> viewModel.fetchWeatherData(),
         backgroundColor: Theme.of(context).primaryColorDark,
         color: Colors.white,
         child: Scaffold(
             appBar: AppBar(
               title: Text('Weather Info'),
             ),
             body: Column(
               children: [
                 SizedBox(height: 20.0,),
                 if(!viewModel.isBusy)...[
                  Padding(
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10,),
                          TextFormField(
                            controller: cityController,
                            focusNode: cityFocusNode,
                            onFieldSubmitted: (_)=> viewModel.submit(cityController.text),
                          ),
                          SizedBox(height: 10,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(viewModel.weatherData['name']),
                              Text(str_city_name),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            children: [
                              Text(str_weather_condition),
                              Text(viewModel.weatherData['weather'][0]['main']),
                            ],
                          ),
                          SizedBox(height: 10,),

                          Row(
                            children: [
                              Text(str_temp),
                              Text(viewModel.weatherData['main']['temp'].toString()),
                            ],
                          ),
                          Row(
                            children: [
                              Text(str_humidity),
                              Text(viewModel.weatherData['main']['humidity'].toString()),
                            ],
                          ),
                          Row(
                            children: [
                              Text(str_wind_speed),
                              Text(viewModel.weatherData['wind']['speed'].toString()),
                            ],
                          )
                        ],
                      )
                  )
                 ]
               ],
             ),
           ),
       );
      },
    );
  }
}