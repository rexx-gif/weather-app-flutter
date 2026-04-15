import 'package:dio/dio.dart';
import 'constants.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      responseType: ResponseType.json,
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Menyisipkan API key ke setiap request yang memanggil API
        options.queryParameters['appid'] = AppConstants.apiKey;
        // Supaya hasil suhunya dalam Celcius
        options.queryParameters['units'] = 'metric';
        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        // Di sini bisa ditambahkan handling error global (misal: lempar exception khusus)
        return handler.next(e);
      },
    ));
  }
}
