import 'package:flutter/material.dart';
import '../../data/models/weather_model.dart';
import '../../data/repositories/weather_repository.dart';

enum WeatherStatus { initial, loading, loaded, error }

class WeatherProvider with ChangeNotifier {
  final WeatherRepository _repository;

  WeatherProvider(this._repository);

  WeatherModel? _weather;
  WeatherStatus _status = WeatherStatus.initial;
  String _errorMessage = '';

  WeatherModel? get weather => _weather;
  WeatherStatus get status => _status;
  String get errorMessage => _errorMessage;

  /// Fungsi utama untuk trigger pengambilan data
  Future<void> fetchWeather() async {
    _status = WeatherStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _weather = await _repository.fetchCurrentWeatherByLocation();
      _status = WeatherStatus.loaded;
    } catch (e) {
      _status = WeatherStatus.error;
      _errorMessage = e.toString();
    } finally {
      notifyListeners();
    }
  }
}
