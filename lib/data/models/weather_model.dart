class WeatherModel {
  final String country;
  final String cityName;
  final double temperature;
  final String description;
  final String iconCode;

  WeatherModel({
    required this.country,
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.iconCode,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    // Mengambil item pertama dari list weather
    final weatherList = json['weather'] as List?;
    final weatherObj = weatherList != null && weatherList.isNotEmpty
        ? weatherList[0]
        : null;

    return WeatherModel(
      country: json['sys']?['country'] ?? 'Unknown Country',
      cityName: json['name'] ?? 'Unknown Location',
      temperature: (json['main']?['temp'] ?? 0).toDouble(),
      description: weatherObj?['description'] ?? 'No Description',
      iconCode: weatherObj?['icon'] ?? '01d', // default icon matahari
    );
  }

  // URL pembantu untuk ambil ikon dari OpenWeatherMap berdasarkan iconCode
  String get iconUrl => 'https://openweathermap.org/img/wn/$iconCode@4x.png';
}
