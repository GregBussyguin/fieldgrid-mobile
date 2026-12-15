import 'package:copel_ds/gen/assets.gen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Componente de vetor para renderizar ilustrações lineares / SVG do copel_ds.
///
/// Uso: `CopelVector.svg(Assets.vectors.contract)`
///
/// Também oferece aliases nomeados para conveniência:
/// `CopelVector.contract(width: 48, height: 48)`
class CopelVector {
  const CopelVector._();

  /// Método base — renderiza qualquer asset SVG do [Assets.vectors].
  static Widget svg(
    String asset, {
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => SvgPicture.asset(
    asset,
    width: width,
    height: height,
    colorFilter: color != null
        ? ColorFilter.mode(color, BlendMode.srcIn)
        : null,
    fit: fit,
  );

  // ─── Vetores Nomeados ────────────────────────────────────────────────────

  /// Vetor de Contrato.
  static Widget contract({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.contract,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );

  /// Vetor de Documento.
  static Widget document({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.document,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );

  /// Vetor de Erro.
  static Widget error({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.error,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );

  /// Vetor de Erro de Identificação (ID Error).
  static Widget idError({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.idError,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );

  /// Vetor do PIX.
  static Widget pix({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.pix,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );

  /// Vetor de Sucesso.
  static Widget success({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.success,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );

  /// Vetor de Tempo Esgotado (Timeout).
  static Widget timeout({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.timeout,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );

  /// Vetor whatsapp.
  static Widget whatsapp({
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.contain,
  }) => svg(
    Assets.vectors.whatsapp,
    width: width,
    height: height,
    color: color,
    fit: fit,
  );
}
