import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelAppbarSer extends StatelessWidget {
  const CopelAppbarSer({
    required this.title,
    super.key,
    this.tagBackgroundColor,
    this.tagBorderColor,
    this.tagTextColor,
    this.onBack,
    this.showBackButton = true,
    this.showCompanyTag = true,
  });
  final String title;

  final Color? tagBackgroundColor;
  final Color? tagBorderColor;
  final Color? tagTextColor;
  final bool showCompanyTag;

  final VoidCallback? onBack;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.pageSurface,
        border: Border(bottom: BorderSide(color: colors.borderNeutral)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: CopelSpacings.spacingXl,
          ),
          child: Row(
            children: [
              if (showBackButton) ...[
                GestureDetector(
                  onTap: onBack ?? () => Navigator.maybePop(context),
                  child: Icon(
                    Icons.chevron_left,
                    color: colors.iconBrand,
                    size: CopelSizes.sizeLg,
                  ),
                ),
                const SizedBox(width: CopelSpacings.spacingSm),
              ],

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: CopelSpacings.spacingMd,
                  ),
                  child: CopelText.headlineLg(text: title, context: context),
                ),
              ),

              if (showCompanyTag) ...[
                const SizedBox(width: 12),
                _Tag(
                  label: 'Copel Serviços',
                  backgroundColor: colors.badgeBlueContrastSurface,
                  borderColor: colors.badgeBorderBlue,
                  textColor: colors.badgeTextBlueContrast,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({
    required this.label,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
  });
  final String label;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: CopelSpacings.spacingXs,
        vertical: CopelSpacings.spacing2xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(CopelSpacings.spacing3xs),
        border: Border.all(color: borderColor),
      ),
      child: CopelText.bodyRegularSm(
        text: label,
        context: context,
        color: textColor,
      ),
    );
  }
}
