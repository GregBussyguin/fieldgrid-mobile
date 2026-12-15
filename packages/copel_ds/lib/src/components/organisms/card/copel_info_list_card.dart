import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum CopelListCardVariant { standard, selected, withArrow, withBadge }

class CopelListCard extends StatelessWidget {
  const CopelListCard({
    required this.title,
    required this.subtitle,
    this.backgroundColor,
    super.key,

    this.leading,
    this.leadingIcon,
    this.leadingInitials,
    this.leadingIconColor,
    this.leadingIconBackground,
    this.leadingIconRounded = true,

    this.trailing,
    this.trailingIcon,
    this.trailingIconColor,
    this.trailingIconBackground,
    this.trailingText,
    this.trailingTextBackground,
    this.trailingTextColor,

    this.badgeText,

    this.showBorder = true,

    this.onTap,
    this.variant = CopelListCardVariant.standard,
    this.maxLines,
    this.overflowText,
  });
  final String title;
  final String subtitle;
  final Color? backgroundColor;

  final Widget? leading;
  final IconData? leadingIcon;
  final String? leadingInitials;
  final Color? leadingIconColor;
  final Color? leadingIconBackground;
  final bool leadingIconRounded;

  final Widget? trailing;
  final IconData? trailingIcon;
  final Color? trailingIconColor;
  final Color? trailingIconBackground;
  final String? trailingText;
  final Color? trailingTextBackground;
  final Color? trailingTextColor;

  final String? badgeText;
  final bool showBorder;

  final VoidCallback? onTap;
  final CopelListCardVariant variant;
  final int? maxLines;
  final bool? overflowText;

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    return Material(
      color: context.copelColors.pageSurface,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadius2xs),
        child: Container(
          padding: const EdgeInsets.all(CopelSpacings.spacingSm),
          decoration: BoxDecoration(
            border: showBorder
                ? Border.all(color: c.borderNeutral, width: 1.2)
                : null,
            borderRadius: BorderRadius.circular(
              CopelBorderRadius.borderRadius2xs,
            ),
            color: backgroundColor ?? c.pageSurface,
          ),
          child: Row(
            children: [
              _buildLeading(context),

              if (_hasLeading()) const SizedBox(width: CopelSpacings.spacingMd),

              Expanded(
                child: Column(
                  spacing: CopelSpacings.spacingXs,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      spacing: CopelSpacings.spacingSm,
                      children: [
                        Expanded(
                          child: CopelText.headlineLg(
                            text: title,
                            maxLines: maxLines,
                            overflowText: overflowText,
                            context: context,
                          ),
                        ),
                        if (_hasTrailingText()) ...[
                          _buildTrailingText(context),
                        ],
                      ],
                    ),
                    CopelText.bodyRegularMd(
                      text: subtitle,
                      context: context,
                      color: c.textSecondary,
                    ),
                  ],
                ),
              ),

              if (_hasNonTextTrailing())
                const SizedBox(width: CopelSpacings.spacingSm),

              _buildNonTextTrailing(context),
            ],
          ),
        ),
      ),
    );
  }

  bool _hasLeading() {
    return leading != null || leadingIcon != null || leadingInitials != null;
  }

  bool _hasTrailingText() {
    return trailingText != null;
  }

  bool _hasNonTextTrailing() {
    return trailing != null ||
        trailingIcon != null ||
        variant == CopelListCardVariant.withArrow ||
        variant == CopelListCardVariant.withBadge;
  }

  Widget _buildLeading(BuildContext context) {
    final c = context.copelColors;

    if (leading != null) {
      return leading!;
    }

    if (leadingInitials != null) {
      final textColor = leadingIconColor ?? c.textPrimary;
      final backgroundColor =
          leadingIconBackground ??
          (leadingIconColor?.withValues(alpha: 0.15) ?? c.fieldDisabledSurface);

      return Container(
        width: CopelSizes.size4xl,
        height: CopelSizes.size4xl,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: leadingIconRounded ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: leadingIconRounded
              ? null
              : BorderRadius.circular(CopelBorderRadius.borderRadius2xs),
          border: Border.all(color: c.borderNeutral, width: 0.5),
        ),
        alignment: Alignment.center,
        child: CopelText.bodyBoldMd(
          text: leadingInitials!.toUpperCase(),
          context: context,
          color: textColor,
        ),
      );
    }

    if (leadingIcon != null) {
      final iconColor = leadingIconColor ?? c.iconNeutralPrimary;
      final backgroundColor =
          leadingIconBackground ??
          (leadingIconColor?.withValues(alpha: 0.15) ?? c.fieldDisabledSurface);

      return Container(
        width: CopelSizes.size4xl,
        height: CopelSizes.size4xl,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: leadingIconRounded ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: leadingIconRounded
              ? null
              : BorderRadius.circular(CopelBorderRadius.borderRadius2xs),
          border: Border.all(color: c.borderNeutral, width: 0.5),
        ),
        alignment: Alignment.center,
        child: Icon(leadingIcon, color: iconColor, size: CopelSizes.sizeLg),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildTrailingText(BuildContext context) {
    final c = context.copelColors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: CopelSpacings.spacingSm),
      decoration: BoxDecoration(
        color:
            trailingTextBackground ?? c.primaryAction.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: CopelSpacings.spacingXs,
            height: CopelSpacings.spacingXs,
            decoration: BoxDecoration(
              color: trailingTextColor ?? c.primaryAction,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: CopelSpacings.spacingXs),
          CopelText.bodyMediumMd(
            text: trailingText!,
            context: context,
            color: trailingTextColor ?? c.primaryAction,
          ),
        ],
      ),
    );
  }

  Widget _buildNonTextTrailing(BuildContext context) {
    final c = context.copelColors;

    if (trailing != null) return trailing!;

    if (trailingIcon != null) {
      final iconColor = trailingIconColor ?? c.iconNeutralPrimary;

      if (trailingIconBackground != null) {
        return Container(
          width: CopelSizes.size3xl,
          height: CopelSizes.size3xl,
          decoration: BoxDecoration(
            color: trailingIconBackground,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Icon(trailingIcon, color: iconColor, size: CopelSizes.sizeLg),
        );
      }

      return Icon(trailingIcon, color: iconColor, size: CopelSizes.sizeLg);
    }

    switch (variant) {
      case CopelListCardVariant.withArrow:
        return Icon(Icons.arrow_forward_ios, size: 16, color: c.textSecondary);

      case CopelListCardVariant.withBadge:
        if (badgeText != null) {
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: CopelSpacings.spacingXs,
              vertical: CopelSpacings.spacing2xs,
            ),
            decoration: BoxDecoration(
              color: c.primaryAction.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(
                CopelBorderRadius.borderRadius2xs,
              ),
            ),
            child: CopelText.bodyRegularSm(
              text: badgeText!,
              context: context,
              color: c.primaryAction,
            ),
          );
        }
        return const SizedBox.shrink();

      case CopelListCardVariant.standard:
      case CopelListCardVariant.selected:
        return const SizedBox.shrink();
    }
  }
}
