import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson04_month04/api_service.dart';
import 'package:lesson04_month04/model/weather_model.dart';
import 'package:lesson04_month04/model/weather_params.dart';
import 'package:equatable/equatable.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final ApiService apiService = ApiService();

  WeatherBloc() : super(WeatherInitial()) {
    on<LoadWeatherEvent>((event, emit) async {
      try{
        emit(LoadingWeatherState());
        final WeatherModel weather = await apiService.getWeather(event.params);
        emit(LoadedWeatherState(weatherModel: weather));
      } catch (e){
        emit(ErrorWeatherState());
      }
    });
  }
}