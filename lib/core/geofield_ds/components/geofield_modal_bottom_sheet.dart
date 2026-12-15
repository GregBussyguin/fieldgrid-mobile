import 'dart:ui';
import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

/// Modal Bottom Sheet customizado do Geofield App.
/// Garante cantos arredondados de 24px no topo, drag handle indicador,
/// espaçamentos internos padronizados e ausência do ícone 'X' por padrão.
class GeofieldModalBottomSheet extends StatelessWidget {
  const GeofieldModalBottomSheet({
    required this.child,
    this.title,
    this.maxHeight,
    this.onClosePressed,
    this.showCloseButton = false,
    super.key,
  });

  final Widget child;
  final String? title;
  final double? maxHeight;
  final VoidCallback? onClosePressed;
  final bool showCloseButton;

  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String? title,
    double? maxHeight,
    VoidCallback? onClosePressed,
    bool showCloseButton = false,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      barrierColor: context.copelColors.pageSurface.withValues(alpha: 0.35),
      backgroundColor: Colors.transparent,
      builder: (context) => GeofieldModalBottomSheet(
        title: title,
        maxHeight: maxHeight,
        onClosePressed: onClosePressed,
        showCloseButton: showCloseButton,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const cardRadius = BorderRadius.all(Radius.circular(24));

    return Material(
      color: Colors.transparent,
      type: MaterialType.transparency,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          CopelSpacings.spacingMd,
          0,
          CopelSpacings.spacingMd,
          CopelSpacings.spacingLg,
        ),
        child: ClipRRect(
          borderRadius: cardRadius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.copelColors.pageSurface.withValues(alpha: 0.96),
                borderRadius: cardRadius,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.35),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight:
                        maxHeight ?? MediaQuery.of(context).size.height * 0.85,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeader(context),
                      Flexible(child: child),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final copelColors = context.copelColors;
    final hasTitle = title != null && title!.trim().isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Drag handle pill superior padronizado
        Padding(
          padding: const EdgeInsets.only(
            top: CopelSpacings.spacingMd,
            bottom: CopelSpacings.spacingSm,
          ),
          child: Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: copelColors.borderLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        if (hasTitle || showCloseButton)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: CopelSpacings.spacingLg,
              vertical: CopelSpacings.spacingSm,
            ),
            child: Row(
              children: [
                Expanded(
                  child: hasTitle
                      ? CopelText.bodyBoldMd(
                          text: title!,
                          color: copelColors.textPrimary,
                          context: context,
                        )
                      : const SizedBox.shrink(),
                ),
                if (showCloseButton)
                  Material(
                    type: MaterialType.transparency,
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: IconButton(
                      icon: CopelIconsSvg.fecharX(
                        color: copelColors.iconNeutralPrimary,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: CopelSpacings.spacing2xl,
                        minHeight: CopelSpacings.spacing2xl,
                      ),
                      onPressed:
                          onClosePressed ?? () => Navigator.of(context).pop(),
                    ),
                  ),
              ],
            ),
          )
        else
          const SizedBox(height: CopelSpacings.spacing2xs),
      ],
    );
  }
}
