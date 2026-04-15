import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'core/api_client.dart';
import 'data/repositories/weather_repository.dart';
import 'data/services/api_service.dart';
import 'data/services/location_service.dart';
import 'presentation/providers/weather_provider.dart';
import 'presentation/screens/weather_home.dart';

void main() {
  // Dependency Injection Sederhana
  final apiClient = ApiClient();
  final apiService = ApiService(apiClient);
  final locationService = LocationService();
  final weatherRepository = WeatherRepository(apiService, locationService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WeatherProvider(weatherRepository),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        textTheme: GoogleFonts.poppinsTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD700),
          brightness: Brightness.dark,
        ),
      ),
      home: const WeatherHome(),
    );
  }
}
