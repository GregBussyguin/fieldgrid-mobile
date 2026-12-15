import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelAppBar extends StatelessWidget {
  const CopelAppBar({
    required this.title,
    this.tagDescription,
    this.tagBackgroundColor,
    this.tagBorderColor,
    this.tagTextColor,
    this.onBack,
    this.showBackButton = true,
    this.showDivider = true,
    this.icon,
    super.key,
  });

  final String title;

  final String? tagDescription;
  final Color? tagBackgroundColor;
  final Color? tagBorderColor;
  final Color? tagTextColor;

  final VoidCallback? onBack;
  final bool showBackButton;
  final bool showDivider;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    final resolvedBackground = tagBackgroundColor ?? const Color(0xFFD1F6F2);
    final resolvedBorder = tagBorderColor ?? const Color(0xFFA3ECE5);
    final resolvedText = tagTextColor ?? const Color(0xFF195456);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.pageSurface,
        border: showDivider
            ? Border(bottom: BorderSide(color: colors.borderNeutral))
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.only(
            left: CopelSpacings.spacingMd,
            right: CopelSpacings.spacingMd,
            top: CopelSpacings.spacingMd,
            bottom: CopelSpacings.spacingXs,
          ),
          child: Row(
            spacing: CopelSpacings.spacingSm,
            children: [
              if (showBackButton)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onBack ?? () => Navigator.maybePop(context),
                    borderRadius: BorderRadius.circular(
                      CopelBorderRadius.borderRadius2xs,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: CopelSpacings.spacingSm,
                        vertical: CopelSpacings.spacingSm,
                      ),
                      child:
                          icon ??
                          CopelIcons.setaEsquerda(color: colors.iconBrand),
                    ),
                  ),
                ),
              Expanded(
                child: GestureDetector(
                  onTap: showBackButton
                      ? (onBack ?? () => Navigator.maybePop(context))
                      : null,
                  child: CopelText.headlineLg(
                    text: title,
                    context: context,
                    maxLines: 1,
                    overflowText: true,
                  ),
                ),
              ),
              if (tagDescription != null)
                CopelTag.custom(
                  label: tagDescription!,
                  backgroundColor: resolvedBackground,
                  borderColor: resolvedBorder,
                  textColor: resolvedText,
                  style: CopelTagStyle.small,
                  iconPosition: CopelTagIconPosition.none,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
