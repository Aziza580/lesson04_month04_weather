part of 'weather_bloc.dart';

sealed class WeatherEvent extends Equatable{
  const WeatherEvent();
}
final class LoadWeatherEvent extends WeatherEvent{
  final WeatherParams params;

  const LoadWeatherEvent({required this.params});

  @override
  List<Object?> get props => [params];
}
