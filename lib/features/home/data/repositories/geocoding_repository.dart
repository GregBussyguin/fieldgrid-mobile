import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:maplibre_gl/maplibre_gl.dart';

abstract class GeocodingRepository {
  Future<GeocodingResult?> searchAddress(String query);
}

class GeocodingResult {
  final LatLng location;
  final String displayName;

  const GeocodingResult({
    required this.location,
    required this.displayName,
  });
}

class GeocodingRepositoryImpl implements GeocodingRepository {
  final http.Client client;

  GeocodingRepositoryImpl({http.Client? client})
      : client = client ?? http.Client();

  @override
  Future<GeocodingResult?> searchAddress(String query) async {
    final text = query.trim();
    if (text.length < 3) return null;

    final curitibaQuery = text.toLowerCase().contains('curitiba')
        ? text
        : '$text, Curitiba, PR, Brasil';

    try {
      // Limit via viewbox (Curitiba area) + bounded=1 + countrycodes=br
      final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(curitibaQuery)}&format=json&limit=5&countrycodes=br&viewbox=-49.389,-25.346,-49.183,-25.602&bounded=1',
      );
      final response = await client.get(
        uri,
        headers: {'User-Agent': 'FieldGridMobile/1.0 (contact@fieldgrid.dev)'},
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
        for (final item in data) {
          if (item is! Map<String, dynamic>) continue;
          final latStr = item['lat'] as String?;
          final lonStr = item['lon'] as String?;
          final displayName = item['display_name'] as String? ?? text;

          if (latStr != null && lonStr != null) {
            final lat = double.tryParse(latStr);
            final lon = double.tryParse(lonStr);

            // Validação estrita de limitação geográfica em Curitiba e Região
            if (lat != null &&
                lon != null &&
                lat >= -25.65 &&
                lat <= -25.28 &&
                lon >= -49.45 &&
                lon <= -49.10) {
              return GeocodingResult(
                location: LatLng(lat, lon),
                displayName: displayName,
              );
            }
          }
        }
      }
    } catch (_) {
      // Ignora falhas de rede ou timeout
    }
    return null;
  }
}

final geocodingRepositoryProvider = Provider<GeocodingRepository>((ref) {
  return GeocodingRepositoryImpl();
});
