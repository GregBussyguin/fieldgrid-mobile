import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelBasicCard extends StatelessWidget {
  const CopelBasicCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    super.key,
    this.onTap,
    this.iconBackgroundColor,
    this.trailingIcon,
    this.backgroundColor,
  });

  final String title;
  final String subtitle;
  final Widget icon;
  final VoidCallback? onTap;
  final Color? iconBackgroundColor;
  final Widget? trailingIcon;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: CopelSpacings.spacingMd,
          vertical: CopelSpacings.spacingSm,
        ),
        decoration: BoxDecoration(
          color: backgroundColor ?? context.copelColors.pageSurface,
          borderRadius: BorderRadius.circular(
            CopelBorderRadius.borderRadius2xs,
          ),
          border: Border.all(
            color: context.copelColors.borderNeutral,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: CopelSizes.size4xl,
              height: CopelSizes.size4xl,
              decoration: BoxDecoration(
                color:
                    iconBackgroundColor ??
                    context.copelColors.lightBrandSurface,
                borderRadius: BorderRadius.circular(
                  CopelBorderRadius.borderRadius2xs,
                ),
              ),
              child: Center(
                child: SizedBox(
                  width: CopelSizes.size4xl / 2,
                  height: CopelSizes.size4xl / 2,
                  child: icon,
                ),
              ),
            ),

            const SizedBox(width: CopelSpacings.spacingMd),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CopelText.bodyBoldMd(
                    text: title,
                    context: context,
                    color: context.copelColors.textPrimary,
                  ),
                  CopelText.bodyRegularMd(
                    text: subtitle,
                    context: context,
                    color: context.copelColors.textSecondary,
                  ),
                ],
              ),
            ),
            const SizedBox(width: CopelSpacings.spacingXs),
            if (trailingIcon != null) ...[
              Row(mainAxisSize: MainAxisSize.min, children: [trailingIcon!]),
            ],
          ],
        ),
      ),
    );
  }
}
