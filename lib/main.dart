import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'weather_service.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final cityController = TextEditingController();
  final weatherService = WeatherService();

  String cityName = '';
  String temperature = '';
  String condition = '';
  String iconUrl = '';

  Future<void> getWeather() async {
    final data = await weatherService.fetchWeather(cityController.text);

    setState(() {
      cityName = data['name'];
      temperature = data['main']['temp'].toString();
      condition = data['weather'][0]['main'];

      String iconCode = data['weather'][0]['icon'];
      iconUrl = 'https://openweathermap.org/img/wn/$iconCode@2x.png';
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( backgroundColor: Colors.pink,
        title: const Text('Weather App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(

          
          children: [
            TextField(
              controller: cityController,
              decoration: const InputDecoration(
                labelText: 'Enter City',
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: getWeather,
              child: const Text('Get Weather'),
            ),

            const SizedBox(height: 30),

            if (iconUrl.isNotEmpty)
              Image.network(iconUrl),

            if (cityName.isNotEmpty)
              Text(
                cityName,
                style: const TextStyle(fontSize:30, fontWeight: FontWeight.bold),
              ),

            if (temperature.isNotEmpty)
              Text(
                '$temperature°C',
                style: const TextStyle(fontSize: 24),
              ),

            if (condition.isNotEmpty)
              Text(
                condition,
                style: const TextStyle(fontSize: 24),
              ),
          ],
        ),
      ),
    );
  }
}
