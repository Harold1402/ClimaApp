
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class WeatherDetailScreen extends StatelessWidget {
  const WeatherDetailScreen({super.key});

  String weatherDescription(int code) {
    if (code == 0) return 'Despejado';
    if (code <= 3) return 'Parcialmente nublado';
    if (code == 45 || code == 48) return 'Neblina';
    if (code >= 51 && code <= 67) return 'Lluvia';
    if (code >= 71 && code <= 77) return 'Nieve';
    if (code >= 80 && code <= 82) return 'Chubascos';
    if (code >= 95) return 'Tormenta';
    return 'Variable';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FC),
      appBar: AppBar(
        title: const Text('Detalle del clima'),
        backgroundColor: const Color(0xFFF2F6FC),
        foregroundColor: const Color(0xFF174B87),
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, child) {
          final weather = provider.weather;

          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(provider.error!),
                  ElevatedButton(
                    onPressed: () => provider.loadWeather(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (weather == null) {
            return const Center(
              child: Text('No hay información disponible'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      const Icon(
                        Icons.cloud,
                        size: 85,
                        color: Color(0xFF2878D0),
                      ),
                      Text(
                        '${provider.city}, ${provider.country}',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF174B87),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${weather.temperature.toStringAsFixed(1)} °C',
                        style: const TextStyle(
                          fontSize: 45,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2878D0),
                        ),
                      ),
                      Text(
                        weatherDescription(weather.weatherCode),
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Información detallada',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF174B87),
                  ),
                ),
                const SizedBox(height: 15),
                _detailItem(
                  Icons.water_drop,
                  'Humedad',
                  '${weather.humidity.toStringAsFixed(0)} %',
                ),
                _detailItem(
                  Icons.air,
                  'Velocidad del viento',
                  '${weather.windSpeed.toStringAsFixed(1)} km/h',
                ),
                _detailItem(
                  Icons.thermostat,
                  'Sensación térmica',
                  '${weather.apparentTemperature.toStringAsFixed(1)} °C',
                ),
                _detailItem(
                  Icons.cloud,
                  'Código meteorológico',
                  '${weather.weatherCode}',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _detailItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF2878D0),
          size: 30,
        ),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
