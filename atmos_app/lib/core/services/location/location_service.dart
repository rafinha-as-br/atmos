import 'dart:convert';
import 'package:http/http.dart' as http;

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  final String _baseUrl = 'https://nominatim.openstreetmap.org/search';

  Future<List<LocationSuggestion>> getSuggestions(String query) async {
    if (query.trim().isEmpty) return [];

    final url = Uri.parse(
      '$_baseUrl?q=${Uri.encodeComponent(query)}&format=json&addressdetails=1&limit=10',
    );

    try {
      final response = await http.get(
        url,
        headers: {
          'Accept': 'application/json',
          'User-Agent': 'flutter-location-search-app',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        return data
            .map((item) => _NominatimResultDto.fromJson(item))
            .where((e) => e != null)
            .map((e) => e!.toSuggestion())
            .toList();
      }
    } catch (_) {
      // log opcional
    }

    return [];
  }
}

class LocationSuggestion {
  final String cityName;
  final String regionName;
  final String countryName;
  final double lat;
  final double lon;

  LocationSuggestion({
    required this.cityName,
    required this.regionName,
    required this.countryName,
    required this.lat,
    required this.lon,
  });
}

class _NominatimResultDto {
  final String city;
  final String state;
  final String country;
  final double lat;
  final double lon;

  _NominatimResultDto({
    required this.city,
    required this.state,
    required this.country,
    required this.lat,
    required this.lon,
  });

  static _NominatimResultDto? fromJson(Map<String, dynamic> json) {
    final address = json['address'] ?? {};

    String pickFirst(List<String> keys) {
      for (final key in keys) {
        final value = address[key];
        if (value != null && value.toString().isNotEmpty) {
          return value.toString();
        }
      }
      return '';
    }

    final city = pickFirst([
      'city',
      'town',
      'village',
      'municipality',
      'hamlet',
      'county',
      'state_district',
    ]);

    final state = pickFirst([
      'state',
      'region',
      'province',
      'state_district',
      'county',
    ]);

    final country = address['country'] ?? '';

    final lat = double.tryParse(json['lat'].toString());
    final lon = double.tryParse(json['lon'].toString());

    if (lat == null || lon == null || country.isEmpty) {
      return null;
    }

    return _NominatimResultDto(
      city: city,
      state: state,
      country: country,
      lat: lat,
      lon: lon,
    );
  }

  LocationSuggestion toSuggestion() {
    return LocationSuggestion(
      cityName: city,
      regionName: state,
      countryName: country,
      lat: lat,
      lon: lon,
    );
  }
}