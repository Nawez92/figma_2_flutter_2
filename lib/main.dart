import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF6B48FF), Color(0xFF9B59B6)],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Location and Temperature
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            '  North America',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Max: 24°C    Min: 18°C',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
                  child: const Text(
                    '7 Day Forecast',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // 7-Day Forecast Tabs
                Container(
                  height: 100,
                  margin: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      ForecastTab(day: '   Mon   ', temp: '   19°C   ', icon: Icons.wb_cloudy_outlined), // Partly cloudy
                      ForecastTab(day: '   Tue   ', temp: '   18°C   ', icon: Icons.cloud), // Cloudy
                      ForecastTab(day: '   Wed   ', temp: '   18°C   ', icon: Icons.shower), // Rainy
                      ForecastTab(day: '   Thu   ', temp: '   19°C   ', icon: Icons.wb_sunny), // Sunny
                    ],
                  ),
                ),
                // Air Quality Section
                Container(
                  margin: const EdgeInsets.all(24.0),
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'AIR QUALITY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '3 Low Health Risk                                     ',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 22,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'See more',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                // Sunrise and UV Index
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 2.0), // White border for Sunrise
                          borderRadius: BorderRadius.circular(12), // Rounded corners
                        ),
                        child: Column(
                          children: const [
                            Icon(Icons.wb_sunny, color: Colors.white),
                            SizedBox(height: 16, width: 150,),
                            Text(
                              'Sunrise',
                              style: TextStyle(color: Colors.white70, fontSize: 18),
                            ),
                            Text(
                              '5:28 AM',
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                            Text(
                              'Sunset: 7:25 PM',
                              style: TextStyle(color: Colors.white70, fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 2.0), // White border for UV Index
                          borderRadius: BorderRadius.circular(12), // Rounded corners
                        ),
                        child: Column(
                          children: const [
                            Icon(Icons.wb_iridescent, color: Colors.white),
                            SizedBox(height: 16, width: 150,),
                            Text(
                              'UV INDEX',
                              style: TextStyle(color: Colors.white70, fontSize: 18),
                            ),
                            Text(
                              '4',
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                            Text(
                              'Moderate',
                              style: TextStyle(color: Colors.white70, fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ForecastTab extends StatelessWidget {
  final String day;
  final String temp;
  final IconData icon;

  const ForecastTab({super.key, required this.day, required this.temp, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.purple.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 24), // Add the weather icon
          const SizedBox(height: 4),
          Text(
            day,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            temp,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}