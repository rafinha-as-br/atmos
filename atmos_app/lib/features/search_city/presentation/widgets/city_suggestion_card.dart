import 'package:atmos_app/core/services/location/location_service.dart';
import 'package:flutter/material.dart';

import '../../../../app/providers/location_controller.dart';

class CitySuggestionCard extends StatelessWidget {
  const CitySuggestionCard({
    super.key,
    required this.locationSuggestion,
  });

  final LocationSuggestion locationSuggestion;

  @override
  Widget build(BuildContext context) {
    final city = locationSuggestion.cityName;
    final region = locationSuggestion.regionName;
    final country = locationSuggestion.countryName;

    final lat = locationSuggestion.lat.toStringAsFixed(4);
    final lon = locationSuggestion.lon.toStringAsFixed(4);

    final regionCountry = region.isEmpty
        ? country
        : '$region, $country';

    return InkWell(
      onTap: (){
        LocationController().updateCoordinates(
          locationSuggestion.lat,
          locationSuggestion.lon,
        );
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              city,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              'Lat: $lat   Lon: $lon',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              regionCountry,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}