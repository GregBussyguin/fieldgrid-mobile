import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/route_details_entity.dart';

final osrmDatasourceProvider = Provider<OsrmDataSource>((ref) {
  return OsrmDataSourceImpl();
});

abstract class OsrmDataSource {
  Future<List<LatLng>> fetchRoutePoints({
    required LatLng origin,
    required LatLng destination,
  });

  Future<RouteDetailsEntity?> fetchRouteDetails({
    required LatLng origin,
    required LatLng destination,
  });

  Future<RouteDetailsEntity?> fetchMultiPointRouteDetails({
    required List<LatLng> waypoints,
  });

  Future<List<LatLng>> fetchMultiPointRoute({
    required List<LatLng> waypoints,
  });
}

class _CachedRouteEntry {
  final RouteDetailsEntity details;
  final DateTime timestamp;

  _CachedRouteEntry({required this.details, required this.timestamp});

  bool get isExpired =>
      DateTime.now().difference(timestamp) > const Duration(minutes: 5);
}

class OsrmDataSourceImpl implements OsrmDataSource {
  final http.Client client;
  final Map<String, _CachedRouteEntry> _cache = {};
  final Map<String, Future<RouteDetailsEntity?>> _inFlightRequests = {};
  DateTime? _lastRequestTime;

  static const Duration _minRequestInterval = Duration(milliseconds: 350);
  static const Duration _perEndpointTimeout = Duration(seconds: 5);
  static const int _maxCacheEntries = 50;

  OsrmDataSourceImpl({http.Client? client}) : client = client ?? http.Client();

  @override
  Future<List<LatLng>> fetchRoutePoints({
    required LatLng origin,
    required LatLng destination,
  }) async {
    final details = await fetchRouteDetails(origin: origin, destination: destination);
    return details?.points ?? [origin, destination];
  }

  @override
  Future<RouteDetailsEntity?> fetchRouteDetails({
    required LatLng origin,
    required LatLng destination,
  }) async {
    return fetchMultiPointRouteDetails(waypoints: [origin, destination]);
  }

  @override
  Future<List<LatLng>> fetchMultiPointRoute({
    required List<LatLng> waypoints,
  }) async {
    final details = await fetchMultiPointRouteDetails(waypoints: waypoints);
    return details?.points ?? waypoints;
  }

  @override
  Future<RouteDetailsEntity?> fetchMultiPointRouteDetails({
    required List<LatLng> waypoints,
  }) async {
    if (waypoints.length < 2) return null;

    final cacheKey = waypoints
        .map((p) => '${p.latitude.toStringAsFixed(5)},${p.longitude.toStringAsFixed(5)}')
        .join(';');

    // 1. Verificação de Cache em Memória
    final cached = _cache[cacheKey];
    if (cached != null && !cached.isExpired) {
      debugPrint('[OsrmDataSource] Retornando rota do cache para $cacheKey');
      return cached.details;
    }

    // 2. Deduplicação de Requisições Concorrentes (In-Flight)
    if (_inFlightRequests.containsKey(cacheKey)) {
      debugPrint('[OsrmDataSource] Reutilizando requisição em andamento para $cacheKey');
      return _inFlightRequests[cacheKey]!;
    }

    final future = _executeFetchRoute(waypoints, cacheKey);
    _inFlightRequests[cacheKey] = future;

    try {
      return await future;
    } finally {
      _inFlightRequests.remove(cacheKey);
    }
  }

  Future<RouteDetailsEntity?> _executeFetchRoute(
    List<LatLng> waypoints,
    String cacheKey,
  ) async {
    // 3. Mecanismo de Rate Limiting / Intervalo Mínimo de Segurança
    if (_lastRequestTime != null) {
      final elapsed = DateTime.now().difference(_lastRequestTime!);
      if (elapsed < _minRequestInterval) {
        await Future.delayed(_minRequestInterval - elapsed);
      }
    }
    _lastRequestTime = DateTime.now();

    final coordinatesString = waypoints
        .map((p) => '${p.longitude.toStringAsFixed(6)},${p.latitude.toStringAsFixed(6)}')
        .join(';');

    final endpoints = [
      'https://router.project-osrm.org/route/v1/driving/$coordinatesString?overview=full&geometries=geojson&steps=true',
      'https://routing.openstreetmap.de/routed-car/route/v1/driving/$coordinatesString?overview=full&geometries=geojson&steps=true',
    ];

    for (final endpoint in endpoints) {
      try {
        final response = await client.get(
          Uri.parse(endpoint),
          headers: const {
            'User-Agent': 'GeofieldApp/1.0 (Flutter App)',
            'Accept': 'application/json',
          },
        ).timeout(_perEndpointTimeout);

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          if (data['routes'] != null && (data['routes'] as List).isNotEmpty) {
            final route = data['routes'][0];
            final double totalDistance = (route['distance'] as num?)?.toDouble() ?? 0.0;
            final double totalDuration = (route['duration'] as num?)?.toDouble() ?? 0.0;
            final List coordinates = route['geometry']['coordinates'] ?? [];

            final routePoints = coordinates.map((coord) {
              return LatLng(
                (coord[1] as num).toDouble(),
                (coord[0] as num).toDouble(),
              );
            }).toList();

            final List<RouteStepEntity> parsedSteps = [];
            if (route['legs'] != null && (route['legs'] as List).isNotEmpty) {
              for (final leg in route['legs']) {
                if (leg['steps'] != null) {
                  for (final step in leg['steps']) {
                    final double dist = (step['distance'] as num?)?.toDouble() ?? 0.0;
                    final double dur = (step['duration'] as num?)?.toDouble() ?? 0.0;
                    final String name = step['name']?.toString() ?? '';
                    final maneuver = step['maneuver'] ?? {};
                    final String mType = maneuver['type']?.toString() ?? '';
                    final String mMod = maneuver['modifier']?.toString() ?? '';
                    final List location = maneuver['location'] ?? [0, 0];
                    final stepLocation = LatLng(
                      (location[1] as num).toDouble(),
                      (location[0] as num).toDouble(),
                    );
                    parsedSteps.add(
                      RouteStepEntity(
                        distanceMeters: dist,
                        durationSeconds: dur,
                        streetName: name,
                        maneuverType: mType,
                        maneuverModifier: mMod,
                        location: stepLocation,
                      ),
                    );
                  }
                }
              }
            }

            final result = RouteDetailsEntity(
              points: routePoints,
              totalDistanceMeters: totalDistance,
              totalDurationSeconds: totalDuration,
              steps: parsedSteps,
            );

            // Armazena no cache LRU
            if (_cache.length >= _maxCacheEntries) {
              _cache.remove(_cache.keys.first);
            }
            _cache[cacheKey] = _CachedRouteEntry(
              details: result,
              timestamp: DateTime.now(),
            );

            return result;
          }
        } else {
          debugPrint('[OsrmDataSource] Endpoint $endpoint retornou código ${response.statusCode}');
        }
      } on TimeoutException {
        debugPrint('[OsrmDataSource] Timeout ($_perEndpointTimeout) no endpoint $endpoint');
      } catch (e) {
        debugPrint('[OsrmDataSource] Erro ao buscar detalhes da rota no endpoint ($endpoint): $e');
      }
    }

    return null;
  }
}
