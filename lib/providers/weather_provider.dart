import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../models/city_model.dart';
import '../services/weather_service.dart';
import '../services/city_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  final CityService _cityService = CityService();

  WeatherModel? weather;

  bool isLoading = false;
  bool isSearching = false;

  String? error;
  String city = 'Guayaquil';
  String country = 'Ecuador';

  List<CityModel> searchResults = [];
  List<CityModel> favorites = [];
  CityModel? currentCity;

  Future<void> loadWeather({
    double latitude = -2.170998,
    double longitude = -79.922359,
    String cityName = 'Guayaquil',
    String countryName = 'Ecuador',
    
  }) async {
    isLoading = true;
    error = null;
    city = cityName;
    country = countryName;
    currentCity = CityModel(
      name: cityName,
      country: countryName,
      latitude: latitude,
      longitude: longitude,
    );
    notifyListeners();

    try {
      weather = await _weatherService.getWeather(
        latitude,
        longitude,
      );
    } catch (e) {
      error = 'No se pudo obtener el clima. Intenta nuevamente.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchCities(String name) async {
    if (name.trim().length < 2) {
      searchResults = [];
      notifyListeners();
      return;
    }

    isSearching = true;
    notifyListeners();

    try {
      searchResults = await _cityService.searchCities(name.trim());
    } catch (e) {
      searchResults = [];
    } finally {
      isSearching = false;
      notifyListeners();
    }
  }

  Future<void> selectCity(CityModel selectedCity) async {
    searchResults = [];

    await loadWeather(
      latitude: selectedCity.latitude,
      longitude: selectedCity.longitude,
      cityName: selectedCity.name,
      countryName: selectedCity.country,
    );
  }


  // Recuperar favoritos guardados
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedCities = prefs.getStringList('favorite_cities') ?? [];

    favorites = savedCities.map((city) {
      return CityModel.fromJson(jsonDecode(city));
    }).toList();

    notifyListeners();
  }

  // Comprobar si una ciudad es favorita
  bool isFavorite(CityModel city) {
    return favorites.any(
      (item) =>
          item.name == city.name &&
          item.country == city.country,
    );
  }

  // Agregar o eliminar una ciudad favorita
  Future<void> toggleFavorite(CityModel city) async {
    if (isFavorite(city)) {
      favorites.removeWhere(
        (item) =>
            item.name == city.name &&
            item.country == city.country,
      );
    } else {
      favorites.add(city);
    }

    final prefs = await SharedPreferences.getInstance();

    final savedCities = favorites.map((item) {
      return jsonEncode(item.toJson());
    }).toList();

    await prefs.setStringList('favorite_cities', savedCities);

    notifyListeners();
  }

}
