import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson04_month04/bloc/weather_bloc.dart';
import 'package:lesson04_month04/model/weather_params.dart';


class WeatherPage extends StatefulWidget{

  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage>{
  final WeatherBloc _weatherBloc = WeatherBloc();

  @override
  void initState() {
    _weatherBloc.add(LoadWeatherEvent(params: WeatherParams(
      latitude: 42.8746, 
      longitude: 74.5698, 
      currentWeather: true),
      ),
      );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: Center(
      child: BlocBuilder<WeatherBloc, WeatherState>(
        bloc: _weatherBloc,
        builder: (context, state) {
          if (state is LoadingWeatherState) {
            return CircularProgressIndicator();
          }
          if (state is ErrorWeatherState) {
            return Text('Ошибка', style: TextStyle(fontSize: 50, color: Colors.red),
            );
          }
          if (state is LoadedWeatherState) {
            return Text('${state.weatherModel.tem.temperature} ${state.weatherModel.temUnit.temperature}',
            style: TextStyle(fontSize: 50),
            );
          }
          return Text('FLUTTER 03');
        },
        ),
    ),
   );
  }
}