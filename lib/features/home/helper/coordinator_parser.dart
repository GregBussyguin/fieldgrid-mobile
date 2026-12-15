import 'package:maplibre_gl/maplibre_gl.dart';

class CoordinatorParser {
  static LatLng newLocation(String values) {
    try {
      final parts = values.split(',');
      if (parts.length != 2) throw Exception();

      final lat = double.parse(parts[0].trim());
      final lng = double.parse(parts[1].trim());

      return LatLng(lat, lng);
    } catch (e) {
      throw Exception('Formato inválido! Use: Latitude, Longitude');
    }
  }
}
