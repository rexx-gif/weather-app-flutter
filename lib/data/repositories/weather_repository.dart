import '../models/weather_model.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';

class WeatherRepository {
  final ApiService _apiService;
  final LocationService _locationService;

  WeatherRepository(this._apiService, this._locationService);

  /// Alur kerja: Ambil koordinat GPS -> Panggil API -> Ambil Model Cuaca
  Future<WeatherModel> fetchCurrentWeatherByLocation() async {
    try {
      final position = await _locationService.getCurrentLocation();
      return await _apiService.fetchWeather(
        position.latitude,
        position.longitude,
      );
    } catch (e) {
      // Re-throw exception agar ditangkap oleh Provider/UI
      rethrow;
    }
  }
}
