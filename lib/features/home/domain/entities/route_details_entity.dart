import 'package:maplibre_gl/maplibre_gl.dart';

class RouteStepEntity {
  final double distanceMeters;
  final double durationSeconds;
  final String streetName;
  final String maneuverType;
  final String maneuverModifier;
  final LatLng location;

  const RouteStepEntity({
    required this.distanceMeters,
    required this.durationSeconds,
    required this.streetName,
    required this.maneuverType,
    required this.maneuverModifier,
    required this.location,
  });
}

class RouteDetailsEntity {
  final List<LatLng> points;
  final double totalDistanceMeters;
  final double totalDurationSeconds;
  final List<RouteStepEntity> steps;

  const RouteDetailsEntity({
    required this.points,
    required this.totalDistanceMeters,
    required this.totalDurationSeconds,
    this.steps = const [],
  });

  RouteDetailsEntity copyWith({
    List<LatLng>? points,
    double? totalDistanceMeters,
    double? totalDurationSeconds,
    List<RouteStepEntity>? steps,
  }) {
    return RouteDetailsEntity(
      points: points ?? this.points,
      totalDistanceMeters: totalDistanceMeters ?? this.totalDistanceMeters,
      totalDurationSeconds: totalDurationSeconds ?? this.totalDurationSeconds,
      steps: steps ?? this.steps,
    );
  }
}
