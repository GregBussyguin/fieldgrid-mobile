import 'package:copel_ds/gen/assets.gen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Componente para renderizar ilustrações completas / SVG do copel_ds.
///
/// Uso: `CopelIllustration.svg(Assets.vectors.illustrations.documento)`
///
/// Também oferece aliases nomeados para conveniência:
/// `CopelIllustration.documento(width: 120, height: 120)`
class CopelIllustration {
  const CopelIllustration._();

  /// Método base — renderiza qualquer asset SVG de ilustração de
  /// `Assets.vectors.illustrations`.
  static Widget svg(
    String asset, {
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) =>
      SvgPicture.asset(
        asset,
        width: width,
        height: height,
        colorFilter: color != null
            ? ColorFilter.mode(color, BlendMode.srcIn)
            : null,
        fit: fit,
      );

  // ─── Ilustrações Nomeadas ────────────────────────────────────────────────

  /// Ilustração de Documento.
  static Widget documento({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) =>
      svg(
        Assets.vectors.illustrations.documento,
        width: width,
        height: height,
        color: color,
        fit: fit,
      );

  /// Ilustração de Em Progresso (In Progress).
  static Widget inProgress({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) =>
      svg(
        Assets.vectors.illustrations.inProgress,
        width: width,
        height: height,
        color: color,
        fit: fit,
      );

  /// Ilustração de Prancheta com Erro (Prancheta Erro).
  static Widget pranchetaErro({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) =>
      svg(
        Assets.vectors.illustrations.pranchetaErro,
        width: width,
        height: height,
        color: color,
        fit: fit,
      );
}
