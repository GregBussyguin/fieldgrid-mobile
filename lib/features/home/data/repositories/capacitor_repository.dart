import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'capacitor_repository.g.dart';

class CapacitorRepository {
  Future<List<dynamic>> getcapacitorMarkers() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/converted_map.geojson',
      );
      final data = json.decode(response);
      if (data is Map &&
          data['type'] == 'FeatureCollection' &&
          data['features'] is List) {
        return data['features'] as List<dynamic>;
      } else if (data is List) {
        return data;
      }
      return [];
    } catch (e) {
      debugPrint("Erro ao ler arquivo geojson dos assets: $e");
      return [];
    }
  }

  Future<Map<String, dynamic>?> searchCapacitorById(String query) async {
    try {
      final features = await getcapacitorMarkers();
      final text = query.trim().toLowerCase();
      if (text.isEmpty) return null;

      for (var feature in features) {
        if (feature is! Map) continue;
        final String featureId = (feature['id']?.toString() ?? '')
            .toLowerCase();
        final properties = feature['properties'];
        final String propId =
            (properties is Map ? properties['id']?.toString() ?? '' : '')
                .toLowerCase();
        final String propName =
            (properties is Map ? properties['name']?.toString() ?? '' : '')
                .toLowerCase();

        if (propName == text ||
            featureId == text ||
            propId == text ||
            featureId.replaceAll('node/', '') == text ||
            propId.replaceAll('node/', '') == text ||
            propName.contains(text) ||
            featureId.contains(text) ||
            propId.contains(text)) {
          return Map<String, dynamic>.from(feature);
        }
      }
      return null;
    } catch (e) {
      debugPrint("Erro ao buscar capacitor por ID: $e");
      return null;
    }
  }
}

@riverpod
CapacitorRepository capacitorRepository(CapacitorRepositoryRef ref) {
  return CapacitorRepository();
}
