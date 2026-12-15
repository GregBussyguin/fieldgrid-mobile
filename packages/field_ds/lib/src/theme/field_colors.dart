import 'package:flutter/material.dart';

@immutable
class FieldColors extends ThemeExtension<FieldColors> {
  const FieldColors({
    required this.primaryAction,
    required this.primaryActionHover,
    required this.secondaryAction,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.borderNeutral,
    required this.borderLight,
    required this.borderError,
    required this.borderSuccess,
    required this.pageSurface,
    required this.brandSurface,
    required this.lightBrandSurface,
    required this.iconNeutralPrimary,
    required this.successSurface,
    required this.alertSurface,
    required this.negativeSurface,
    required this.fieldDisabledSurface,
    required this.greySurface,
  });

  final Color primaryAction;
  final Color primaryActionHover;
  final Color secondaryAction;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color borderNeutral;
  final Color borderLight;
  final Color borderError;
  final Color borderSuccess;
  final Color pageSurface;
  final Color brandSurface;
  final Color lightBrandSurface;
  final Color iconNeutralPrimary;
  final Color successSurface;
  final Color alertSurface;
  final Color negativeSurface;
  final Color fieldDisabledSurface;
  final Color greySurface;

  static const light = FieldColors(
    primaryAction: Color(0xFF0284C7),
    primaryActionHover: Color(0xFF0369A1),
    secondaryAction: Color(0xFF0F172A),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textTertiary: Color(0xFF94A3B8),
    borderNeutral: Color(0xFFCBD5E1),
    borderLight: Color(0xFFE2E8F0),
    borderError: Color(0xFFEF4444),
    borderSuccess: Color(0xFF10B981),
    pageSurface: Color(0xFFFFFFFF),
    brandSurface: Color(0xFF0284C7),
    lightBrandSurface: Color(0xFFE0F2FE),
    iconNeutralPrimary: Color(0xFF475569),
    successSurface: Color(0xFF10B981),
    alertSurface: Color(0xFFF59E0B),
    negativeSurface: Color(0xFFEF4444),
    fieldDisabledSurface: Color(0xFFF1F5F9),
    greySurface: Color(0xFFF8FAFC),
  );

  static const dark = FieldColors(
    primaryAction: Color(0xFF38BDF8),
    primaryActionHover: Color(0xFF0EA5E9),
    secondaryAction: Color(0xFFE2E8F0),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    textTertiary: Color(0xFF64748B),
    borderNeutral: Color(0xFF334155),
    borderLight: Color(0xFF1E293B),
    borderError: Color(0xFFF87171),
    borderSuccess: Color(0xFF34D399),
    pageSurface: Color(0xFF0F172A),
    brandSurface: Color(0xFF0284C7),
    lightBrandSurface: Color(0xFF1E293B),
    iconNeutralPrimary: Color(0xFF94A3B8),
    successSurface: Color(0xFF059669),
    alertSurface: Color(0xFFD97706),
    negativeSurface: Color(0xFFDC2626),
    fieldDisabledSurface: Color(0xFF1E293B),
    greySurface: Color(0xFF1E293B),
  );

  @override
  FieldColors copyWith({
    Color? primaryAction,
    Color? primaryActionHover,
    Color? secondaryAction,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? borderNeutral,
    Color? borderLight,
    Color? borderError,
    Color? borderSuccess,
    Color? pageSurface,
    Color? brandSurface,
    Color? lightBrandSurface,
    Color? iconNeutralPrimary,
    Color? successSurface,
    Color? alertSurface,
    Color? negativeSurface,
    Color? fieldDisabledSurface,
    Color? greySurface,
  }) {
    return FieldColors(
      primaryAction: primaryAction ?? this.primaryAction,
      primaryActionHover: primaryActionHover ?? this.primaryActionHover,
      secondaryAction: secondaryAction ?? this.secondaryAction,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      borderNeutral: borderNeutral ?? this.borderNeutral,
      borderLight: borderLight ?? this.borderLight,
      borderError: borderError ?? this.borderError,
      borderSuccess: borderSuccess ?? this.borderSuccess,
      pageSurface: pageSurface ?? this.pageSurface,
      brandSurface: brandSurface ?? this.brandSurface,
      lightBrandSurface: lightBrandSurface ?? this.lightBrandSurface,
      iconNeutralPrimary: iconNeutralPrimary ?? this.iconNeutralPrimary,
      successSurface: successSurface ?? this.successSurface,
      alertSurface: alertSurface ?? this.alertSurface,
      negativeSurface: negativeSurface ?? this.negativeSurface,
      fieldDisabledSurface: fieldDisabledSurface ?? this.fieldDisabledSurface,
      greySurface: greySurface ?? this.greySurface,
    );
  }

  @override
  FieldColors lerp(ThemeExtension<FieldColors>? other, double t) {
    if (other is! FieldColors) return this;
    return FieldColors(
      primaryAction: Color.lerp(primaryAction, other.primaryAction, t)!,
      primaryActionHover: Color.lerp(primaryActionHover, other.primaryActionHover, t)!,
      secondaryAction: Color.lerp(secondaryAction, other.secondaryAction, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      borderNeutral: Color.lerp(borderNeutral, other.borderNeutral, t)!,
      borderLight: Color.lerp(borderLight, other.borderLight, t)!,
      borderError: Color.lerp(borderError, other.borderError, t)!,
      borderSuccess: Color.lerp(borderSuccess, other.borderSuccess, t)!,
      pageSurface: Color.lerp(pageSurface, other.pageSurface, t)!,
      brandSurface: Color.lerp(brandSurface, other.brandSurface, t)!,
      lightBrandSurface: Color.lerp(lightBrandSurface, other.lightBrandSurface, t)!,
      iconNeutralPrimary: Color.lerp(iconNeutralPrimary, other.iconNeutralPrimary, t)!,
      successSurface: Color.lerp(successSurface, other.successSurface, t)!,
      alertSurface: Color.lerp(alertSurface, other.alertSurface, t)!,
      negativeSurface: Color.lerp(negativeSurface, other.negativeSurface, t)!,
      fieldDisabledSurface: Color.lerp(fieldDisabledSurface, other.fieldDisabledSurface, t)!,
      greySurface: Color.lerp(greySurface, other.greySurface, t)!,
    );
  }
}
