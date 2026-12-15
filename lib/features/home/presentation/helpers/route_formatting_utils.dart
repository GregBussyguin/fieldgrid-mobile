import 'package:flutter/material.dart';

abstract class RouteFormattingUtils {
  static String formatDuration(double seconds) {
    if (seconds <= 0) return '0 min';
    final totalMinutes = (seconds / 60).round();
    if (totalMinutes < 60) {
      return '$totalMinutes min';
    }
    final hours = totalMinutes ~/ 60;
    final remainingMinutes = totalMinutes % 60;
    if (remainingMinutes == 0) {
      return '$hours h';
    }
    return '$hours h $remainingMinutes min';
  }

  static String formatEtaClockTime(double durationSeconds) {
    if (durationSeconds <= 0) return '--:--';
    final arrivalTime = DateTime.now().add(
      Duration(seconds: durationSeconds.round()),
    );
    final hour = arrivalTime.hour.toString().padLeft(2, '0');
    final minute = arrivalTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  static String formatDistance(double meters) {
    if (meters <= 0) return '0 m';
    if (meters < 1000) {
      return '${meters.round()} m';
    }
    final km = meters / 1000.0;
    return '${km.toStringAsFixed(1).replaceAll('.', ',')} km';
  }

  static IconData getManeuverIcon({
    required String maneuverType,
    required String modifier,
  }) {
    final type = maneuverType.toLowerCase();
    final mod = modifier.toLowerCase();

    if (type.contains('arrive')) {
      return Icons.flag_rounded;
    }

    if (mod.contains('slight left')) {
      return Icons.turn_slight_left_rounded;
    }
    if (mod.contains('slight right')) {
      return Icons.turn_slight_right_rounded;
    }
    if (mod.contains('left')) {
      return Icons.turn_left_rounded;
    }
    if (mod.contains('right')) {
      return Icons.turn_right_rounded;
    }
    if (mod.contains('sharp left')) {
      return Icons.turn_sharp_left_rounded;
    }
    if (mod.contains('sharp right')) {
      return Icons.turn_sharp_right_rounded;
    }
    if (type.contains('straight') || mod.contains('straight')) {
      return Icons.straight_rounded;
    }

    return Icons.navigation_rounded;
  }
}
