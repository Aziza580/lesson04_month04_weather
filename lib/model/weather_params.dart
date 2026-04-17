class WeatherParams {
  final double latitude;
  final double longitude;
  final bool currentWeather;

  WeatherParams({required this.latitude, required this.longitude, required this.currentWeather});

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'current_weather': currentWeather,
    };
  }
}