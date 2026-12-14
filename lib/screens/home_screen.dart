
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  String weatherDescription(int code) {
    if (code == 0) return 'Despejado';
    if (code <= 3) return 'Parcialmente nublado';
    if (code == 45 || code == 48) return 'Neblina';
    if (code <= 67 && code >= 51) return 'Lluvia';
    if (code >= 71 && code <= 77) return 'Nieve';
    if (code >= 80 && code <= 82) return 'Chubascos';
    if (code >= 95) return 'Tormenta';
    return 'Variable';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FC),
      body: SafeArea(
        child: Consumer<WeatherProvider>(
          builder: (context, provider, child) {
            final weather = provider.weather;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ClimaApp',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF174B87),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Consulta el clima de tu ciudad',
                    style: TextStyle(color: Colors.blueGrey),
                  ),
                  const SizedBox(height: 25),

                  // Buscador con formulario y validaciones
                  Form(
                    key: _formKey,
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: 'Buscar ciudad...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: provider.isSearching
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),

                      autovalidateMode: AutovalidateMode.onUserInteraction,

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Ingresa el nombre de una ciudad';
                        }

                        if (value.trim().length < 2) {
                          return 'Escribe al menos 2 caracteres';
                        }

                        return null;
                      },

                      onChanged: (value) {
                        provider.searchCities(value);
                      },
                    ),
                  ),

                  // Resultados de búsqueda
                  if (provider.searchResults.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: provider.searchResults.map((city) {
                          return ListTile(
                            leading: const Icon(
                              Icons.location_on,
                              color: Color(0xFF2878D0),
                            ),
                            title: Text(city.name),
                            subtitle: Text(city.country),
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              provider.selectCity(city);
                            },
                          );
                        }).toList(),
                      ),
                    ),

                  const SizedBox(height: 25),

                  // Tarjeta del clima
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF2878D0),
                          Color(0xFF174B87),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                          if (provider.currentCity != null)
                            Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                onPressed: () {
                                  provider.toggleFavorite(provider.currentCity!);
                                },
                                icon: Icon(
                                  provider.isFavorite(provider.currentCity!)
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.white,
                                  size: 30,
                                ),
                                tooltip: 'Agregar a favoritos',
                              ),
                            ),  


                        Text(
                          '${provider.city}, ${provider.country}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),

                        if (provider.isLoading)
                          const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        else if (provider.error != null)
                          Column(
                            children: [
                              const Icon(
                                Icons.cloud_off,
                                color: Colors.white,
                                size: 60,
                              ),
                              Text(
                                provider.error!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    provider.loadWeather(),
                                child: const Text(
                                  'Reintentar',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          )
                        else if (weather != null) ...[
                          Icon(
                            weather.weatherCode == 0
                                ? Icons.wb_sunny
                                : Icons.cloud,
                            color: Colors.amber,
                            size: 80,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${weather.temperature.toStringAsFixed(1)}°C',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            weatherDescription(weather.weatherCode),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ],

                        const SizedBox(height: 15),
                        const Text(
                          'Temperatura actual',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Información del clima',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF174B87),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      _weatherInfo(
                        Icons.water_drop,
                        'Humedad',
                        weather == null
                            ? '-- %'
                            : '${weather.humidity.toStringAsFixed(0)} %',
                      ),
                      const SizedBox(width: 12),
                      _weatherInfo(
                        Icons.air,
                        'Viento',
                        weather == null
                            ? '-- km/h'
                            : '${weather.windSpeed.toStringAsFixed(1)} km/h',
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      _weatherInfo(
                        Icons.thermostat,
                        'Sensación',
                        weather == null
                            ? '-- °C'
                            : '${weather.apparentTemperature.toStringAsFixed(1)} °C',
                      ),
                      const SizedBox(width: 12),
                      _weatherInfo(
                        Icons.cloud,
                        'Estado',
                        weather == null
                            ? 'Pendiente'
                            : weatherDescription(weather.weatherCode),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _weatherInfo(
    IconData icon,
    String title,
    String value,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFF2878D0),
              size: 30,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(color: Colors.blueGrey),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
