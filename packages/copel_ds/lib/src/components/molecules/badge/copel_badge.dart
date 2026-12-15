import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum _CopelBadgeType {
  active,
  analysis,
  waiting,
  cancellation,
  canceled,
  custom,
}

enum CopelBadgeIconPosition { left, right, none }

class CopelBadge extends StatelessWidget {
  const CopelBadge._({
    required this.label,
    required this._type,
    super.key,
    this.isTextOnly = false,
    this.customIcon,
    this.iconPosition = CopelBadgeIconPosition.left,
    this.customBackgroundColor,
    this.customTextColor,
    this.borderColor,
    this.showBackground = true,
    this.onTap,
    this.isRounded = false,
    this.trailingIcon,
  });

  factory CopelBadge.active({
    Key? key,
    String label = 'Active',
    CopelBadgeIconPosition iconPosition = CopelBadgeIconPosition.left,
    bool showBackground = true,
    VoidCallback? onTap,
    bool? isRounded = false,
  }) => CopelBadge._(
    key: key,
    label: label,
    type: _CopelBadgeType.active,
    iconPosition: iconPosition,
    showBackground: showBackground,
    onTap: onTap,
    isRounded: isRounded,
  );

  factory CopelBadge.inAnalysis({
    Key? key,
    String label = 'In analysis',
    CopelBadgeIconPosition iconPosition = CopelBadgeIconPosition.left,
    bool showBackground = true,
    VoidCallback? onTap,
  }) => CopelBadge._(
    key: key,
    label: label,
    type: _CopelBadgeType.analysis,
    iconPosition: iconPosition,
    showBackground: showBackground,
    onTap: onTap,
  );

  factory CopelBadge.onHold({
    Key? key,
    String label = 'On hold',
    CopelBadgeIconPosition iconPosition = CopelBadgeIconPosition.left,
    bool showBackground = true,
    VoidCallback? onTap,
  }) => CopelBadge._(
    key: key,
    label: label,
    type: _CopelBadgeType.waiting,
    iconPosition: iconPosition,
    showBackground: showBackground,
    onTap: onTap,
  );

  factory CopelBadge.canceling({
    Key? key,
    String label = 'Canceling',
    CopelBadgeIconPosition iconPosition = CopelBadgeIconPosition.left,
    bool showBackground = true,
    VoidCallback? onTap,
  }) => CopelBadge._(
    key: key,
    label: label,
    type: _CopelBadgeType.cancellation,
    iconPosition: iconPosition,
    showBackground: showBackground,
    onTap: onTap,
  );

  factory CopelBadge.cancelled({
    Key? key,
    String label = 'Cancelled',
    CopelBadgeIconPosition iconPosition = CopelBadgeIconPosition.left,
    bool showBackground = true,
    VoidCallback? onTap,
  }) => CopelBadge._(
    key: key,
    label: label,
    type: _CopelBadgeType.canceled,
    iconPosition: iconPosition,
    showBackground: showBackground,
    onTap: onTap,
  );

  factory CopelBadge.custom({
    required String label,
    Key? key,
    Widget? icon,
    Color? backgroundColor,
    Color? textColor,
    Color? borderColor,
    bool isTextOnly = false,
    bool showBackground = true,
    VoidCallback? onTap,
    Widget? trailingIcon,
    bool? isRounded = false,
    CopelBadgeIconPosition iconPosition = CopelBadgeIconPosition.left,
  }) {
    return CopelBadge._(
      key: key,
      label: label,
      type: _CopelBadgeType.custom,
      isTextOnly: isTextOnly,
      customIcon: icon,
      borderColor: borderColor,
      iconPosition: iconPosition,
      customBackgroundColor: backgroundColor ?? Colors.transparent,
      customTextColor: textColor,
      showBackground: showBackground,
      isRounded: isRounded,
      trailingIcon: trailingIcon,
      onTap: onTap,
    );
  }

  final String label;
  final _CopelBadgeType _type;
  final bool isTextOnly;
  final bool? isRounded;
  final Widget? customIcon;
  final CopelBadgeIconPosition iconPosition;

  final Color? customBackgroundColor;
  final Color? customTextColor;
  final bool showBackground;
  final VoidCallback? onTap;
  final Color? borderColor;
  final Widget? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final config = _getBadgeConfig(context);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(
          top: CopelSpacings.spacing2xs,
          bottom: CopelSpacings.spacing2xs,
          left: CopelSpacings.spacingXs,
          right: CopelSpacings.spacingXs,
        ),
        decoration: BoxDecoration(
          color: showBackground ? config.backgroundColor : Colors.transparent,
          borderRadius: BorderRadius.circular(
            isRounded == true
                ? CopelBorderRadius.borderRadiusFull
                : CopelBorderRadius.borderRadius2xs,
          ),
          border: showBackground && config.borderColor != null
              ? Border.all(color: config.borderColor!)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: _buildContent(config, context),
        ),
      ),
    );
  }

  List<Widget> _buildContent(_BadgeConfig config, BuildContext context) {
    final textWidget = CopelText.tagMd(
      text: label,
      context: context,
      color: customTextColor ?? config.textColor,
    );

    if (isTextOnly) return [textWidget];
    if (iconPosition == CopelBadgeIconPosition.none) return [textWidget];

    final iconWidget = config.icon ?? const SizedBox.shrink();
    final trailing = trailingIcon ?? const SizedBox.shrink();
    const spacing = SizedBox(width: CopelSpacings.spacingXs);

    if (iconPosition == CopelBadgeIconPosition.right) {
      return [textWidget, spacing, iconWidget, spacing, trailing];
    }

    return [iconWidget, spacing, textWidget, spacing, trailing];
  }

  _BadgeConfig _getBadgeConfig(BuildContext context) {
    final c = context.copelColors;
    return switch (_type) {
      _CopelBadgeType.active => _BadgeConfig(
        backgroundColor: c.badgeGreenContrastSurface,
        textColor: showBackground ? c.badgeGreenContrast : c.badgeGreenContrast,
        iconColor: showBackground ? c.iconGreen : c.iconGreen,
        icon: CopelIconsSvg.checkOkCirculo(
          color: showBackground ? c.iconGreen : c.iconGreen,
        ),
        borderColor: c.badgeBorderGreen,
      ),
      _CopelBadgeType.analysis => _BadgeConfig(
        backgroundColor: c.badgeSurfaceYellowContrast,
        textColor: showBackground
            ? c.badgetextYellowContrast
            : c.badgetextYellowContrast,
        iconColor: showBackground ? c.alertPrimary : c.alertPrimary,
        icon: CopelIconsSvg.relogioTempoAguarde(
          color: showBackground ? c.alertPrimary : c.alertPrimary,
        ),
        borderColor: c.badgeBorderYellow,
      ),
      _CopelBadgeType.waiting => _BadgeConfig(
        backgroundColor: c.badgeSurfaceRedContrast,
        textColor: showBackground
            ? c.badgeTextRedContrast
            : c.badgeTextRedContrast,
        iconColor: showBackground
            ? c.buttonPrimaryDestructiveBg
            : c.buttonPrimaryDestructiveBg,
        icon: CopelIconsSvg.alertaDenunciaAviso(
          color: showBackground
              ? c.buttonPrimaryDestructiveBg
              : c.buttonPrimaryDestructiveBg,
        ),
        borderColor: c.badgeBorderRed,
      ),
      _CopelBadgeType.cancellation => _BadgeConfig(
        backgroundColor: c.badgeGreyLightSurface,
        textColor: showBackground ? c.badgeGreyIcon : c.badgeGreyIcon,
        iconColor: showBackground ? c.badgeGreyIcon : c.badgeGreyIcon,
        icon: CopelIconsSvg.relogioTempoAguarde(
          color: showBackground ? c.badgeGreyIcon : c.badgeGreyIcon,
        ),
        borderColor: c.badgeBorderGrey,
      ),
      _CopelBadgeType.canceled => _BadgeConfig(
        backgroundColor: c.badgeGreyLightSurface,
        textColor: showBackground ? c.badgeGreyIcon : c.badgeGreyIcon,
        iconColor: showBackground ? c.badgeGreyIcon : c.badgeGreyIcon,
        icon: CopelIconsSvg.pararParadoStop(
          color: showBackground ? c.badgeGreyIcon : c.badgeGreyIcon,
        ),
        borderColor: c.badgeBorderGrey,
      ),
      _CopelBadgeType.custom => _BadgeConfig(
        backgroundColor: customBackgroundColor ?? Colors.transparent,
        textColor: customTextColor ?? c.textPrimary,
        iconColor: customTextColor ?? c.textPrimary,
        borderColor: borderColor,
        icon: isTextOnly
            ? null
            : (customIcon ??
                  CopelIconsSvg.checkOk(
                    color: customTextColor ?? c.textPrimary,
                  )),
      ),
    };
  }
}

class _BadgeConfig {
  _BadgeConfig({
    required this.backgroundColor,
    required this.textColor,
    this.iconColor,
    this.icon,
    this.borderColor,
  });
  final Color backgroundColor;
  final Color textColor;
  final Color? iconColor;
  final Widget? icon;
  final Color? borderColor;
}
