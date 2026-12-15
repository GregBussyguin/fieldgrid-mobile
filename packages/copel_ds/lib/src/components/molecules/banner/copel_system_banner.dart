import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum CopelSystemBannerVariant {
  custom,
  success,
  destructive,
  info,
}

/// Um banner de sistema para mensagens informativas, alertas ou erros.
///
/// Segue a especificação do Design System 2.0 Copel.
class CopelSystemBanner extends StatelessWidget {
  const CopelSystemBanner({
    required this.title,
    required this.icon,
    required this.contentColor,
    required this.titleColor,
    required this.borderColor,
    this.description,
    this.backgroundColor,
    this.isSimple = false,
    super.key,
  }) : variant = CopelSystemBannerVariant.custom;

  const CopelSystemBanner.success({
    required this.title,
    this.description,
    this.isSimple = false,
    super.key,
  }) : variant = CopelSystemBannerVariant.success,
       backgroundColor = null,
       borderColor = null,
       contentColor = null,
       titleColor = null,
       icon = null;

  const CopelSystemBanner.destructive({
    required this.title,
    this.description,
    this.isSimple = false,
    super.key,
  }) : variant = CopelSystemBannerVariant.destructive,
       backgroundColor = null,
       borderColor = null,
       contentColor = null,
       titleColor = null,
       icon = null;

  const CopelSystemBanner.info({
    required this.title,
    this.description,
    this.isSimple = false,
    super.key,
  }) : variant = CopelSystemBannerVariant.info,
       backgroundColor = null,
       borderColor = null,
       contentColor = null,
       titleColor = null,
       icon = null;

  /// A variante do banner, que define as cores e o ícone.
  final CopelSystemBannerVariant variant;

  /// A cor de fundo do banner.
  final Color? backgroundColor;

  /// O título do banner.
  final String title;

  /// A descrição detalhada do banner.
  final String? description;

  /// Define se o título usa o peso simples.
  final bool isSimple;

  /// O icone do banner
  final Widget? icon;

  /// A cor do conteudo do banner
  final Color? contentColor;

  /// A cor do titulo do banner
  final Color? titleColor;

  /// A cor da borda do banner
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    final Color effectiveBackgroundColor;
    final Color effectiveBorderColor;
    final Color effectiveContentColor;
    final Color effectiveTitleColor;
    final Widget effectiveIcon;

    switch (variant) {
      case CopelSystemBannerVariant.success:
        effectiveBackgroundColor = c.successLightSurface;
        effectiveBorderColor = c.borderSuccess;
        effectiveContentColor = c.successText;
        effectiveTitleColor = c.successPrimary;
        effectiveIcon = CopelIcons.checkOkCirculo(color: c.successPrimary);
      case CopelSystemBannerVariant.destructive:
        effectiveBackgroundColor = c.lightNegativeSurface;
        effectiveBorderColor = c.borderError;
        effectiveContentColor = c.negativeText;
        effectiveTitleColor = c.negativePrimary;
        effectiveIcon = CopelIcons.alertaCirculo(color: c.negativePrimary);
      case CopelSystemBannerVariant.info:
        effectiveBackgroundColor = c.lightInfoSurface;
        effectiveBorderColor = c.infoPrimary;
        effectiveContentColor = c.infoText;
        effectiveTitleColor = c.infoPrimary;
        effectiveIcon = CopelIcons.informacaoInfo(color: c.iconInfo);
      case CopelSystemBannerVariant.custom:
        effectiveBackgroundColor = backgroundColor ?? c.pageSurface;
        effectiveBorderColor = borderColor!;
        effectiveContentColor = contentColor!;
        effectiveTitleColor = titleColor!;
        effectiveIcon = icon!;
    }

    final description = this.description;
    final hasDescription = description != null && description.trim().isNotEmpty;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        border: Border.all(color: effectiveBorderColor),
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadius2xs),
      ),
      child: Padding(
        padding: const EdgeInsets.all(CopelSpacings.spacingMd),
        child: Row(
          children: [
            effectiveIcon,
            const SizedBox(width: CopelSpacings.spacingSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isSimple)
                    CopelText.bodyMediumMd(
                      text: title,
                      context: context,
                      color: effectiveTitleColor,
                    )
                  else
                    CopelText.bodySemiBoldMd(
                      text: title,
                      context: context,
                      color: effectiveTitleColor,
                    ),
                  if (hasDescription) ...[
                    const SizedBox(height: CopelSpacings.spacing2xs),
                    CopelText.bodyRegularMd(
                      text: description,
                      context: context,
                      color: effectiveContentColor,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
