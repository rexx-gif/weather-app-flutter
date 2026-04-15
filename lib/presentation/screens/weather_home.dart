import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<WeatherProvider>().fetchWeather());
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();

    return Scaffold(
      body: SafeArea(child: _buildBody(weatherProvider)),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBody(WeatherProvider provider) {
    if (provider.status == WeatherStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFFFD700)),
      );
    }

    if (provider.status == WeatherStatus.error) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 60),
            const SizedBox(height: 16),
            Text(provider.errorMessage, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => provider.fetchWeather(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700),
              ),
              child: const Text(
                'Try Again',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      );
    }

    if (provider.status == WeatherStatus.loaded && provider.weather != null) {
      final weather = provider.weather!;
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(weather.cityName, weather.country),
            const SizedBox(height: 40),
            _buildMainWeatherSection(
              weather.description,
              weather.temperature,
              weather.iconUrl,
            ),
            const SizedBox(height: 60),
            _buildForecastHeader(),
            const SizedBox(height: 20),
            _buildForecastList(),
            const SizedBox(height: 40),
          ],
        ),
      );
    }

    return const Center(child: Text('Waiting for location...'));
  }

  Widget _buildHeader(String city, String country) {
    final dateStr = DateFormat('dd, MMM yyyy').format(DateTime.now());
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dateStr,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.white, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    '${city.toUpperCase()}, $country',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(
                    Icons.wb_sunny_outlined,
                    color: Colors.grey,
                    size: 18,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFD700),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.nightlight_round,
                    color: Colors.black,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainWeatherSection(String desc, double temp, String iconUrl) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // World Map Background
            Opacity(
              opacity: 0.15,
              child: Image.asset(
                'images/map.png',
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            // Big Weather Icon (Using high-res shadow/glow if possible)
            Column(
              children: [
                Hero(
                  tag: 'weather-icon',
                  child: Image.network(
                    iconUrl,
                    width: 220,
                    height: 220,
                    fit: BoxFit.contain,
                  ),
                ),
                Text(
                  desc.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              temp.toStringAsFixed(0),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 100,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 15.0),
              child: Text(
                '°',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 60,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildForecastHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Forecast',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 14),
        ],
      ),
    );
  }

  Widget _buildForecastList() {
    final mockForecast = [
      {'time': '01:00 pm', 'temp': '11', 'icon': '01d'},
      {'time': '04:00 pm', 'temp': '10', 'icon': '09d'},
      {'time': '07:00 pm', 'temp': '8', 'icon': '10d'},
      {'time': '10:00 pm', 'temp': '7', 'icon': '13d'},
    ];

    return SizedBox(
      height: 140,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: mockForecast.length,
        itemBuilder: (context, index) {
          final item = mockForecast[index];
          return Container(
            width: 90,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item['time']!,
                  style: const TextStyle(color: Colors.grey, fontSize: 10),
                ),
                Image.network(
                  'https://openweathermap.org/img/wn/${item['icon']}@2x.png',
                  width: 40,
                ),
                Text(
                  '${item['temp']}°',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 70,
      margin: const EdgeInsets.only(bottom: 20, left: 30, right: 30),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(35),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.home_filled, color: Colors.white),
          Icon(Icons.search, color: Colors.grey),
          Icon(Icons.explore_outlined, color: Colors.grey),
          Icon(Icons.person_outline, color: Colors.grey),
        ],
      ),
    );
  }
}
