import 'package:dio/dio.dart';
import '../../core/api_client.dart';
import '../models/weather_model.dart';

class ApiService {
  final ApiClient _apiClient;

  ApiService(this._apiClient);

  /// Fetch cuaca berdasarkan latitude dan longitude
  Future<WeatherModel> fetchWeather(double lat, double lon) async {
    try {
      final response = await _apiClient.dio.get(
        '/weather',
        queryParameters: {
          'lat': lat,
          'lon': lon,
        },
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load weather data');
      }
    } on DioException catch (e) {
      // DioException menghandle error network secara spesifik
      final errorMessage = e.response?.data['message'] ?? 'Something went wrong';
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }
}
