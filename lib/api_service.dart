import 'package:dio/dio.dart';
import 'package:lesson04_month04/model/weather_model.dart';
import 'package:lesson04_month04/model/weather_params.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: "https://api.open-meteo.com/v1/"));

Future<WeatherModel> getWeather(WeatherParams params) async {
  final Response response = await _dio.get(
    'forecast',
    queryParameters: params.toJson(),
  );
  return WeatherModel.fromJson(response.data);
}
}

