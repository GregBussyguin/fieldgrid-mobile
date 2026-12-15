import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum _CopelTagType {
  active,
  analysis,
  waiting,
  canceling,
  canceled,
  vencimentoProximo,
  custom,
  open,
  approachingDue,
  overdue,
  paid,
  primary,
  success,
  warning,
  error,
  info,
  neutral,
}

enum CopelTagStyle { square, rounded, small }

enum CopelTagIconPosition { left, right, none }

class CopelTag extends StatelessWidget {
  const CopelTag._({
    required this.label,
    required this._type,
    super.key,
    this.style = CopelTagStyle.square,
    this.customIcon,
    this.iconPosition = CopelTagIconPosition.left,
    this.showCloseButton = false,
    this.noFill = true,
    this.onClose,
    this.onTap,
    this.customBackgroundColor,
    this.customTextColor,
    this.customBorderColor,
  });

  /// Factory for a Ativo
  factory CopelTag.active({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.active,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for an Em analise
  factory CopelTag.inAnalysis({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.analysis,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a No Aguardo
  factory CopelTag.onHold({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.waiting,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a Cancelado
  factory CopelTag.canceled({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.canceled,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a Em cancelamento
  factory CopelTag.canceling({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.canceling,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a "Vencimento Próximo" tag (Yellow Contrast)
  factory CopelTag.vencimentoProximo({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.vencimentoProximo,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a Aberta
  factory CopelTag.open({
    required String label,
    Key? key,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.open,
    noFill: false,
    onTap: onTap,
  );

  /// Factory for a Approaching Due
  factory CopelTag.approachingDue({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.approachingDue,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a Overdue
  factory CopelTag.overdue({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.overdue,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a Paid
  factory CopelTag.paid({
    required String label,
    Key? key,
    CopelTagStyle style = CopelTagStyle.square,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.paid,
    style: style,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
  );

  /// Factory for a fully custom tag
  factory CopelTag.custom({
    required String label,
    required Color backgroundColor,
    required Color textColor,
    Key? key,
    Color? borderColor,
    CopelTagStyle style = CopelTagStyle.square,
    Widget? icon,
    CopelTagIconPosition iconPosition = CopelTagIconPosition.left,
    bool showCloseButton = false,
    bool noFill = false,
    VoidCallback? onClose,
    VoidCallback? onTap,
  }) => CopelTag._(
    key: key,
    label: label,
    type: _CopelTagType.custom,
    style: style,
    customIcon: icon,
    iconPosition: iconPosition,
    showCloseButton: showCloseButton,
    noFill: noFill,
    onClose: onClose,
    onTap: onTap,
    customBackgroundColor: backgroundColor,
    customTextColor: textColor,
    customBorderColor: borderColor,
  );

  // Factories added from DIADE-490 branch
  factory CopelTag.primary({
    required String label,
    Widget? leadingIcon,
    VoidCallback? onDismiss,
    VoidCallback? onTap,
    Key? key,
  }) => CopelTag._(
    label: label,
    type: _CopelTagType.primary,
    customIcon: leadingIcon,
    showCloseButton: onDismiss != null,
    onClose: onDismiss,
    onTap: onTap,
    key: key,
    noFill: false,
  );

  factory CopelTag.success({
    required String label,
    Widget? leadingIcon,
    VoidCallback? onDismiss,
    VoidCallback? onTap,
    Key? key,
  }) => CopelTag._(
    label: label,
    type: _CopelTagType.success,
    customIcon: leadingIcon,
    showCloseButton: onDismiss != null,
    onClose: onDismiss,
    onTap: onTap,
    key: key,
    noFill: false,
  );

  factory CopelTag.warning({
    required String label,
    Widget? leadingIcon,
    VoidCallback? onDismiss,
    VoidCallback? onTap,
    Key? key,
  }) => CopelTag._(
    label: label,
    type: _CopelTagType.warning,
    customIcon: leadingIcon,
    showCloseButton: onDismiss != null,
    onClose: onDismiss,
    onTap: onTap,
    key: key,
    noFill: false,
  );

  factory CopelTag.error({
    required String label,
    Widget? leadingIcon,
    VoidCallback? onDismiss,
    VoidCallback? onTap,
    Key? key,
  }) => CopelTag._(
    label: label,
    type: _CopelTagType.error,
    customIcon: leadingIcon,
    showCloseButton: onDismiss != null,
    onClose: onDismiss,
    onTap: onTap,
    key: key,
    noFill: false,
  );

  factory CopelTag.info({
    required String label,
    Widget? leadingIcon,
    VoidCallback? onDismiss,
    VoidCallback? onTap,
    Key? key,
  }) => CopelTag._(
    label: label,
    type: _CopelTagType.info,
    customIcon: leadingIcon,
    showCloseButton: onDismiss != null,
    onClose: onDismiss,
    onTap: onTap,
    key: key,
    noFill: false,
  );

  factory CopelTag.neutral({
    required String label,
    Widget? leadingIcon,
    VoidCallback? onDismiss,
    VoidCallback? onTap,
    Key? key,
  }) => CopelTag._(
    label: label,
    type: _CopelTagType.neutral,
    customIcon: leadingIcon,
    showCloseButton: onDismiss != null,
    onClose: onDismiss,
    onTap: onTap,
    key: key,
    noFill: false,
  );

  final String label;
  final _CopelTagType _type;
  final CopelTagStyle style;
  final Widget? customIcon;
  final CopelTagIconPosition iconPosition;
  final bool showCloseButton;
  final bool noFill;
  final VoidCallback? onClose;
  final VoidCallback? onTap;

  final Color? customBackgroundColor;
  final Color? customTextColor;
  final Color? customBorderColor;

  @override
  Widget build(BuildContext context) {
    final config = _getTagConfig(context);

    final borderRadius = style == CopelTagStyle.rounded
        ? CopelBorderRadius.borderRadiusFull
        : CopelBorderRadius.borderRadius2xs;

    final content = _buildContent(config, context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: CopelSpacings.spacingXs,
          vertical: CopelSpacings.spacing2xs,
        ),
        decoration: noFill
            ? null
            : BoxDecoration(
                color: customBackgroundColor ?? config.backgroundColor,
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(
                  color: customBorderColor ?? config.borderColor,
                ),
              ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: content,
        ),
      ),
    );
  }

  List<Widget> _buildContent(_TagConfig config, BuildContext context) {
    final children = <Widget>[];

    // Left Icon
    if (iconPosition == CopelTagIconPosition.left) {
      final icon = customIcon ?? config.icon;
      if (icon != null) {
        children
          ..add(
            SizedBox(
              width: 20,
              height: 20,
              child: icon,
            ),
          )
          ..add(const SizedBox(width: CopelSpacings.spacingXs));
      }
    }

    // Label
    children.add(
      style == CopelTagStyle.small
          ? CopelText.bodyMediumSm(
              text: label,
              context: context,
              color: customTextColor ?? config.textColor,
            )
          : CopelText.bodyRegularMd(
              text: label,
              context: context,
              color: customTextColor ?? config.textColor,
            ),
    );

    // Right Icon
    if (iconPosition == CopelTagIconPosition.right) {
      final icon = customIcon ?? config.icon;
      if (icon != null) {
        children
          ..add(const SizedBox(width: CopelSpacings.spacingXs))
          ..add(
            SizedBox(
              width: 20,
              height: 20,
              child: icon,
            ),
          );
      }
    }

    // Close Button
    if (showCloseButton) {
      children
        ..add(const SizedBox(width: CopelSpacings.spacingXs))
        ..add(
          GestureDetector(
            onTap: onClose,
            child: CopelIcons.fecharX(
              size: 16,
              color: customTextColor ?? config.textColor,
            ),
          ),
        );
    }

    return children;
  }

  _TagConfig _getTagConfig(BuildContext context) {
    final c = context.copelColors;
    return switch (_type) {
      _CopelTagType.active => _TagConfig(
        backgroundColor: c.badgeGreenContrastSurface,
        borderColor: c.badgeBorderGreen,
        textColor: c.badgeGreenText,
        icon: CopelIcons.checkOkCirculo(color: c.badgeGreenText),
      ),
      _CopelTagType.analysis => _TagConfig(
        backgroundColor: c.badgeYellowContrastSurface,
        borderColor: c.badgeBorderYellow,
        textColor: c.badgeContrastYellowText,
        icon: CopelIcons.relogioTempoAguardo(color: c.badgeContrastYellowText),
      ),
      _CopelTagType.waiting => _TagConfig(
        backgroundColor: c.badgeRedContrastSurface,
        borderColor: c.badgeBorderRed,
        textColor: c.badgeContrastRedText,
        icon: CopelIcons.alertaDenunciaAviso(color: c.badgeRedIcon),
      ),
      _CopelTagType.canceled => _TagConfig(
        backgroundColor: c.badgeGreyContrastSurface,
        borderColor: c.badgeBorderGrey,
        textColor: c.badgeGreyText,
        icon: CopelIcons.pararParadoStop(color: c.badgeGreyIcon),
      ),
      _CopelTagType.canceling => _TagConfig(
        backgroundColor: c.badgeGreyContrastSurface,
        borderColor: c.badgeBorderGrey,
        textColor: c.badgeGreyText,
        icon: CopelIcons.relogioTempoAguardo(color: c.badgeGreyIcon),
      ),
      _CopelTagType.vencimentoProximo => _TagConfig(
        backgroundColor: c.badgeYellowContrastSurface,
        borderColor: c.badgeBorderYellow,
        textColor: c.badgeContrastYellowText,
        icon: CopelIcons.relogioTempoAguardo(color: c.badgeContrastYellowText),
      ),
      _CopelTagType.open => _TagConfig(
        backgroundColor: c.badgeBlueContrastSurface,
        borderColor: c.badgeBorderBlue,
        textColor: c.badgeContrastBlueText,
      ),
      _CopelTagType.approachingDue => _TagConfig(
        backgroundColor: c.badgeYellowContrastSurface,
        borderColor: c.badgeBorderYellow,
        textColor: c.badgeContrastYellowText,
      ),
      _CopelTagType.overdue => _TagConfig(
        backgroundColor: c.badgeRedContrastSurface,
        borderColor: c.badgeBorderRed,
        textColor: c.badgeContrastRedText,
      ),
      _CopelTagType.paid => _TagConfig(
        backgroundColor: c.badgeGreenContrastSurface,
        borderColor: c.badgeBorderGreen,
        textColor: c.badgeContrastGreenText,
      ),
      _CopelTagType.custom => _TagConfig(
        backgroundColor: c.badgeBlueContrastSurface,
        borderColor: c.badgeBorderBlue,
        textColor: c.badgeContrastBlueText,
      ),
      _CopelTagType.primary => _TagConfig(
        backgroundColor: c.lightBrandSurface,
        borderColor: c.brandSurface,
        textColor: c.brandText,
      ),
      _CopelTagType.success => _TagConfig(
        backgroundColor: c.successLightSurface,
        borderColor: c.successSurface,
        textColor: c.successText,
      ),
      _CopelTagType.warning => _TagConfig(
        backgroundColor: c.lightAlertSurface,
        borderColor: c.alertSurface,
        textColor: c.alertText,
      ),
      _CopelTagType.error => _TagConfig(
        backgroundColor: c.lightNegativeSurface,
        borderColor: c.negativeSurface,
        textColor: c.negativeText,
      ),
      _CopelTagType.info => _TagConfig(
        backgroundColor: c.lightInfoSurface,
        borderColor: c.infoSurface,
        textColor: c.infoText,
      ),
      _CopelTagType.neutral => _TagConfig(
        backgroundColor: c.greySurface,
        borderColor: c.borderNeutral,
        textColor: c.textPrimary,
      ),
    };
  }
}

class _TagConfig {
  _TagConfig({
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    this.icon,
  });
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final Widget? icon;
}
