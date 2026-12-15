import 'package:flutter/material.dart';

/// Context extension providing direct access to FieldGrid semantic asset layer tokens
extension GeofieldAssetColorsX on BuildContext {
  /// Subestação (SE) — Electric Indigo
  Color get assetSubestacaoColor => GeofieldAssetColors.subestacao;

  /// Chave (C) — Coral Crimson
  Color get assetChaveColor => GeofieldAssetColors.chave;

  /// Transformador (T) — Electric Amber
  Color get assetTransformadorColor => GeofieldAssetColors.transformador;

  /// Poste (P) — Emerald Green
  Color get assetPosteColor => GeofieldAssetColors.poste;

  /// Capacitor / UC (CAP/UC) — Sky Blue
  Color get assetCapacitorColor => GeofieldAssetColors.capacitor;
}

abstract class GeofieldAssetColors {
  /// Subestação (SE) — Electric Indigo (#6366F1)
  static const Color subestacao = Color(0xFF6366F1);
  static const String subestacaoHex = "#6366F1";

  /// Chave (C) — Coral Crimson (#E11D48)
  static const Color chave = Color(0xFFE11D48);
  static const String chaveHex = "#E11D48";

  /// Transformador (T) — Electric Amber (#F59E0B)
  static const Color transformador = Color(0xFFF59E0B);
  static const String transformadorHex = "#F59E0B";

  /// Poste (P) — Emerald Green (#10B981)
  static const Color poste = Color(0xFF10B981);
  static const String posteHex = "#10B981";

  /// Capacitor / UC (CAP/UC) — Sky Blue (#0284C7)
  static const Color capacitor = Color(0xFF0284C7);
  static const String capacitorHex = "#0284C7";

  /// Linha / Alimentador (L) — Electric Cyan (#06B6D4)
  static const Color linha = Color(0xFF06B6D4);
  static const String linhaHex = "#06B6D4";
}
