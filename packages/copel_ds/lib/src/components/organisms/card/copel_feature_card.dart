import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelFeatureCard extends StatelessWidget {
  const CopelFeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    super.key,
    this.onTap,
    this.iconBackgroundColor,
  });
  final Widget icon;
  final String title;
  final String description;
  final VoidCallback? onTap;
  final Color? iconBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(CopelSpacings.spacingSm),
        decoration: BoxDecoration(
          color: context.copelColors.pageSurface,
          borderRadius: BorderRadius.circular(
            CopelBorderRadius.borderRadius2xs,
          ),
          border: Border.all(
            color: context.copelColors.borderNeutral,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: CopelSizes.size3xl,
              height: CopelSizes.size3xl,
              decoration: BoxDecoration(
                color:
                    iconBackgroundColor ??
                    context.copelColors.lightBrandSurface,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SizedBox(
                  width: CopelSizes.size3xl / 2,
                  height: CopelSizes.size3xl / 2,
                  child: icon,
                ),
              ),
            ),

            const SizedBox(height: CopelSpacings.spacingXs),

            CopelText.bodyBoldMd(
              text: title,
              context: context,
              color: context.copelColors.textPrimary,
            ),

            const SizedBox(height: CopelSpacings.spacingXs),

            CopelText.bodyMediumSm(
              text: description,
              context: context,
              color: context.copelColors.textPrimary,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
