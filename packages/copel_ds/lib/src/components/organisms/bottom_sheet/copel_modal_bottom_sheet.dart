import 'dart:ui';

import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelModalBottomSheet extends StatelessWidget {
  const CopelModalBottomSheet({
    required this.child,
    this.title,
    this.maxHeight,
    this.onClosePressed,
    super.key,
  });

  final Widget child;

  final String? title;

  final double? maxHeight;

  /// Callback customizado para o botão de fechar.
  /// Se não fornecido, o comportamento padrão
  /// será `Navigator.of(context).pop()`.
  final VoidCallback? onClosePressed;

  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String? title,
    double? maxHeight,
    VoidCallback? onClosePressed,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      barrierColor: context.copelColors.pageSurface.withValues(alpha: 0.3),
      backgroundColor: Colors.transparent,
      builder: (context) => CopelModalBottomSheet(
        title: title,
        maxHeight: maxHeight,
        onClosePressed: onClosePressed,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.copelColors.pageSurface,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.copelColors.pageSurface.withValues(alpha: 0.85),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withValues(alpha: 0.2),
                  width: 1.5,
                ),
              ),
            ),
            child: SafeArea(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight:
                      maxHeight ?? MediaQuery.of(context).size.height * 0.9,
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
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: CopelSpacings.spacing3xl,
      padding: const EdgeInsets.symmetric(horizontal: CopelSpacings.spacingMd),
      child: Row(
        children: [
          Expanded(
            child: title != null
                ? CopelText.bodyBoldMd(
                    text: title!,
                    color: context.copelColors.textPrimary,
                    context: context,
                  )
                : const SizedBox.shrink(),
          ),
          Material(
            type: MaterialType.transparency,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: IconButton(
              icon: CopelIconsSvg.fecharX(
                color: context.copelColors.iconNeutralPrimary,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(
                minWidth: CopelSpacings.spacing2xl,
                minHeight: CopelSpacings.spacing2xl,
              ),
              onPressed: onClosePressed ?? () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
