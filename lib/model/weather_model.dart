class WeatherModel {
  final double latitude;
  final double longitude;
  final CurrentWeatherUnits temUnit;
  final WeatherUnits tem;

  WeatherModel({required this.latitude, required this.longitude, required this.temUnit, required this.tem});

  factory WeatherModel.fromJson(Map<String, dynamic> json){
    return WeatherModel(
      latitude: json['latitude'], 
      longitude: json['longitude'],
      temUnit: CurrentWeatherUnits.fromJson(json['current_weather_units']),
      tem: WeatherUnits.fromJson(json['weather_units']),
      );
  }
}

final class CurrentWeatherUnits {
  final String temperature;

  CurrentWeatherUnits({required this.temperature});

  factory CurrentWeatherUnits.fromJson(Map<String, dynamic> json){
    return CurrentWeatherUnits(
       temperature:  json['temperature'], 
      );
  }
}

final class WeatherUnits {
  final double temperature;

  WeatherUnits({required this.temperature});

  factory WeatherUnits.fromJson(Map<String, dynamic> json){
    return WeatherUnits(
       temperature:  json['temperature'], 
      );
  }
}