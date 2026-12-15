import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelIconButton extends StatelessWidget {
  const CopelIconButton({
    required this.icon,
    required this.label,
    super.key,
    this.onTap,
    this.hasBorder = true,
    this.hasShadow = false,
    this.backgroundColor,
    this.iconBackgroundColor,
    this.borderColor,
    this.textColor,
    this.iconColor,
  });
  final Widget icon;
  final String label;
  final VoidCallback? onTap;
  final bool hasBorder;
  final bool hasShadow;

  final Color? backgroundColor;
  final Color? iconBackgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadius2xs),
      child: Container(
        width: 100,
        height: 100,
        padding: const EdgeInsets.all(CopelSpacings.spacing2xs),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            CopelBorderRadius.borderRadius2xs,
          ),
          border: hasBorder
              ? Border.all(color: borderColor ?? c.borderNeutral)
              : null,
          color: backgroundColor ?? c.pageSurface,
          boxShadow: hasShadow
              ? [
                  BoxShadow(
                    color: c.textPrimary.withValues(alpha: 0.08),
                    blurRadius: 11.8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          spacing: CopelSpacings.spacing2xs,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(CopelSpacings.spacingXs),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconBackgroundColor ?? c.backgroundActive,
              ),
              child: icon,
            ),
            CopelText.bodyRegularSm(
              text: label,
              context: context,
              color: textColor ?? c.textPrimary,
              maxLines: 2,
              overflowText: true,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
