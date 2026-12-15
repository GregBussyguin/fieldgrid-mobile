import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelSelectedCard extends StatelessWidget {
  const CopelSelectedCard({
    required this.title,
    required this.description,
    this.icon,
    this.labelTag,
    this.backgroundColorTag,
    super.key,
    this.isSelected = false,
    this.width,
    this.height,
    this.onTap,
  });

  final Widget? icon;
  final String? labelTag;
  final String title;
  final Color? backgroundColorTag;
  final String description;
  final bool isSelected;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: (width != null) ? width : double.infinity,
        height: (height != null) ? height : null,
        padding: const EdgeInsets.all(CopelSpacings.spacingSm),
        decoration: BoxDecoration(
          color: isSelected ? colors.lightBrandSurface : colors.fieldSurface,
          borderRadius: BorderRadius.circular(
            CopelBorderRadius.borderRadius2xs,
          ),
          border: Border.all(
            color: isSelected ? colors.borderSelected : colors.borderNeutral,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                icon ?? const SizedBox.shrink(),
                if (labelTag != null && labelTag!.isNotEmpty)
                  CopelTag.custom(
                    label: labelTag!,
                    textColor: colors.badgeWhiteText,
                    backgroundColor:
                        backgroundColorTag ?? colors.badgeBlueSurface,
                  ),
              ],
            ),
            const SizedBox(height: CopelSpacings.spacingSm),
            CopelText.bodySemiBoldMd(
              text: title,
              overflowText: true,
              context: context,
              color: colors.textPrimary,
            ),
            const SizedBox(height: CopelSpacings.spacingXs),
            CopelText.bodyRegularSm(
              text: description,
              overflowText: true,
              context: context,
              color: colors.textSecondary,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
