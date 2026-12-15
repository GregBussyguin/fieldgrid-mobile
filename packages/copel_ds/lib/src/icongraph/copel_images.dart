import 'package:copel_ds/gen/assets.gen.dart';
import 'package:flutter/widgets.dart';

/// Widget helper para renderizar imagens PNG/bitmap do copel_ds.
///
/// Uso:
/// ```dart
/// CopelImages.image(Assets.images.logoSplashCopel, height: 200)
/// ```
///
/// Ou via alias nomeado:
/// ```dart
/// CopelImages.logoSplash(height: 200)
/// ```
class CopelImages {
  const CopelImages._();

  /// Método base — renderiza qualquer asset de imagem do [Assets.images].
  static Widget image(
    AssetGenImage asset, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
  }) => Image(
    image: asset.provider(),
    width: width,
    height: height,
    fit: fit,
  );

  // ─── Imagens nomeadas ────────────────────────────────────────────────────

  /// Logo da Copel (versão splash — fundo transparente, 496×600 px).
  ///
  /// Uso típico: tela de acesso biométrico e splash screen.
  static Widget logoSplash({double? width, double? height = 200}) =>
      image(Assets.images.logoSplashCopel, width: width, height: height);
}
