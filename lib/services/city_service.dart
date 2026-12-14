
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city_model.dart';

class CityService {
  Future<List<CityModel>> searchCities(String name) async {
    final url = Uri.https(
      'geocoding-api.open-meteo.com',
      '/v1/search',
      {
        'name': name,
        'count': '10',
        'language': 'es',
        'format': 'json',
      },
    );

    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al buscar ciudades');
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List? ?? [];

    return results
        .map((city) => CityModel.fromJson(city))
        .toList();
  }
}
