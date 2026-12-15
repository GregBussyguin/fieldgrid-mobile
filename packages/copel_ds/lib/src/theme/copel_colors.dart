// Os construtores nomeados de CopelColors precisam ser
// declarados após os campos
// por limitação do ThemeExtension, e há muitos membros públicos
// internos de paleta.
import 'dart:math' as math;

import 'package:flutter/material.dart';

@immutable
class CopelColors extends ThemeExtension<CopelColors> {
  const CopelColors({
    required this.primaryAction,
    required this.primaryActionHover,
    required this.secondaryAction,
    required this.secondaryActionHover,
    required this.tertiaryAction,
    required this.tertiaryActionHover,
    required this.complementaryAction,
    required this.complementaryActionHover,
    required this.brand900,
    required this.complementary50,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.brandText,
    required this.complementaryText,
    required this.borderNeutral,
    required this.borderLight,
    required this.borderHover,
    required this.borderFilled,
    required this.borderSelected,
    required this.borderError,
    required this.borderSuccess,
    required this.selectionStrokeDefault,
    required this.selectionStrokeError,
    required this.selectionFillActive,
    required this.selectionFillDefault,
    required this.selectionIconDisabled,
    required this.selectionFillButtonGroup,
    required this.selectionFillDisabled,
    required this.pageSurface,
    required this.lightBrandSurface,
    required this.brandSurface,
    required this.brandHoverSurface,
    required this.successLightSurface,
    required this.successSurface,
    required this.successHoverSurface,
    required this.lightComplementarySurface,
    required this.complementarySurface,
    required this.complementaryHoverSurface,
    required this.lightAlertSurface,
    required this.alertSurface,
    required this.alertHoverSurface,
    required this.lightNegativeSurface,
    required this.lightHoverNegativeSurface,
    required this.negativeSurface,
    required this.negativeHoverSurface,
    required this.lightInfoSurface,
    required this.infoSurface,
    required this.infoHoverSurface,
    required this.fieldDisabledSurface,
    required this.fieldHover,
    required this.greySurface,
    required this.greyHoverSurface,
    required this.successPrimary,
    required this.successText,
    required this.alertPrimary,
    required this.alertText,
    required this.negativePrimary,
    required this.negativeText,
    required this.infoPrimary,
    required this.infoText,
    required this.transparentSurface,

    required this.badgeGreenLightSurface,
    required this.badgeOrangeLightSurface,
    required this.badgeRedLightSurface,
    required this.badgeGreyLightSurface,
    required this.badgeGreyContrastSurface,
    required this.badgeBlueLightSurface,
    required this.badgeGreenSurface,
    required this.badgeOrangeSurface,
    required this.badgeRedSurface,
    required this.badgeRedContrastSurface,
    required this.badgeGreySurface,
    required this.badgeGreyIcon,
    required this.badgeRedIcon,
    required this.badgeGreyText,
    required this.badgeGreyDisabledText,
    required this.badgeYellowSurface,
    required this.badgeYellowContrastSurface,
    required this.badgeBlueSurface,
    required this.badgeContrastGreenText,
    required this.badgeGreenText,
    required this.badgeContrastOrangeText,
    required this.badgeOrangeText,
    required this.badgeContrastRedText,
    required this.badgeRedText,
    required this.badgeContrastBlueText,
    required this.badgeBlueText,
    required this.badgeYellowText,
    required this.badgeContrastYellowText,
    required this.badgeWhiteText,
    required this.buttonPrimaryBg,
    required this.buttonPrimaryBgHover,
    required this.buttonSecondaryBg,
    required this.buttonSecondaryBgHover,
    required this.buttonPrimaryDestructiveBg,
    required this.buttonPrimaryDestructiveBgHover,
    required this.buttonSecondaryDestructiveBg,
    required this.buttonSecondaryDestructiveBgHover,
    required this.buttonDisabledBg,
    required this.buttonComplementaryPrimaryBgHover,
    required this.buttonComplementarySecondaryBgHover,
    required this.navigationControlsBgPrimary,
    required this.navigationControlsActionBg,
    required this.buttonPrimaryText,
    required this.buttonSecondaryText,
    required this.buttonSecondaryTextHover,
    required this.buttonTertiaryText,
    required this.buttonTertiaryTextHover,
    required this.buttonSecondaryDestructiveText,
    required this.buttonSecondaryDestructiveTextHover,
    required this.buttonTertiaryDestructiveText,
    required this.buttonTertiaryDestructiveTextHover,
    required this.buttonComplementarySecondaryText,
    required this.buttonComplementarySecondaryTextHover,
    required this.buttonComplementaryTertiaryText,
    required this.buttonComplementaryTertiaryTextHover,
    required this.buttonDisabledText,
    required this.buttonIconPrimary,
    required this.buttonIconPrimaryHover,
    required this.buttonIconSecondary,
    required this.buttonIconSecondaryHover,
    required this.buttonIconTertiary,
    required this.buttonIconTertiaryHover,
    required this.buttonIconDisabled,
    required this.buttonIconComplementarySecondary,
    required this.buttonIconComplementarySecondaryHover,
    required this.buttonIconComplementaryTertiary,
    required this.buttonIconComplementaryTertiaryHover,
    required this.buttonIconNegativeSecondary,
    required this.buttonIconNegativeSecondaryHover,
    required this.buttonIconNegativeTertiary,
    required this.buttonIconNegativeTertiaryHover,
    required this.iconBrand,
    required this.iconComplementary,
    required this.iconNeutralPrimary,
    required this.iconNeutralSecondary,
    required this.iconNeutralTertiary,
    required this.iconRed,
    required this.iconGreen,
    required this.iconInfo,
    required this.iconSuccess,
    required this.brandAngularGradient,
    required this.neutralAngularGradient,
    required this.backgroundActive,
    required this.backgroundSelected,
    required this.textSelected,
    required this.textActive,
    required this.fieldSurface,
    required this.illustrationSurface,
    required this.illustrationGreenContrast,
    required this.illustrationGreyNeutral,
    required this.illustrationGreyContrast,
    required this.illustrationGreyLight,
    required this.badgeGreenContrastSurface,
    required this.badgeBlueContrastSurface,
    required this.badgeBorderGreen,
    required this.badgeGreenContrast,
    required this.badgeSurfaceYellowContrast,
    required this.badgetextYellowContrast,
    required this.badgeBorderYellow,
    required this.badgeTextRedContrast,
    required this.badgeBorderRed,
    required this.badgeBorderGrey,
    required this.badgeSurfaceBlueContrast,
    required this.badgeTextBlueContrast,
    required this.badgeBorderBlue,
    required this.badgeSurfaceRedContrast,
    required this.badgeTextGrey,
    required this.badgeSurfaceBlue,
    required this.badgeTextWhite,
    required this.badgeIconGrey,
    required this.badgeTurquoiseContrastSurface,
    required this.textTurquoiseContrast,
    required this.badgeTurquoiseBorder,
    required this.badgeSurfaceOrangeContrast,
    required this.textOrangeContrast,
    required this.badgeBorderOrange,
    required this.badgeIconTurquoise,
    required this.complementary950,
  });

  //Actions
  final Color primaryAction;
  final Color primaryActionHover;
  final Color secondaryAction;
  final Color secondaryActionHover;
  final Color tertiaryAction;
  final Color tertiaryActionHover;
  final Color complementaryAction;
  final Color complementaryActionHover;
  final Color brand900;
  final Color complementary50;

  //Texts
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color brandText;
  final Color complementaryText;
  final Color textTurquoiseContrast;
  final Color textOrangeContrast;

  //Borders
  final Color borderNeutral;
  final Color borderLight;
  final Color borderHover;
  final Color borderFilled;
  final Color borderSelected;
  final Color borderError;
  final Color borderSuccess;

  //Selections
  final Color selectionStrokeDefault;
  final Color selectionStrokeError;
  final Color selectionFillActive;
  final Color selectionFillDefault;
  final Color selectionIconDisabled;
  final Color selectionFillButtonGroup;
  final Color selectionFillDisabled;

  //Surfaces
  final Color pageSurface;
  final Color lightBrandSurface;
  final Color brandSurface;
  final Color brandHoverSurface;
  final Color successLightSurface;
  final Color successSurface;
  final Color successHoverSurface;
  final Color lightComplementarySurface;
  final Color complementarySurface;
  final Color complementaryHoverSurface;
  final Color lightAlertSurface;
  final Color alertSurface;
  final Color alertHoverSurface;
  final Color lightNegativeSurface;
  final Color lightHoverNegativeSurface;
  final Color negativeSurface;
  final Color negativeHoverSurface;
  final Color lightInfoSurface;
  final Color infoSurface;
  final Color infoHoverSurface;
  final Color fieldDisabledSurface;
  final Color fieldHover;
  final Color greySurface;
  final Color greyHoverSurface;
  final Color backgroundActive;
  final Color backgroundSelected;
  final Color fieldSurface;

  //System messages
  final Color successPrimary;
  final Color successText;
  final Color alertPrimary;
  final Color alertText;
  final Color negativePrimary;
  final Color negativeText;
  final Color infoPrimary;
  final Color infoText;
  final Color transparentSurface;

  //Badges Surface
  final Color badgeGreenLightSurface;
  final Color badgeGreenContrastSurface;
  final Color badgeBlueContrastSurface;
  final Color badgeOrangeLightSurface;
  final Color badgeRedLightSurface;
  final Color badgeGreyLightSurface;
  final Color badgeGreyContrastSurface;
  final Color badgeBlueLightSurface;
  final Color badgeYellowSurface;
  final Color badgeYellowContrastSurface;
  final Color badgeBlueSurface;
  final Color badgeGreenSurface;
  final Color badgeOrangeSurface;
  final Color badgeRedSurface;
  final Color badgeRedContrastSurface;
  final Color badgeGreySurface;

  //Badges Icon
  final Color badgeGreyIcon;
  final Color badgeRedIcon;

  //Badges Text
  final Color badgeGreyText;
  final Color badgeGreyDisabledText;
  final Color badgeContrastGreenText;
  final Color badgeGreenText;
  final Color badgeContrastOrangeText;
  final Color badgeOrangeText;
  final Color badgeContrastRedText;
  final Color badgeRedText;
  final Color badgeContrastBlueText;
  final Color badgeBlueText;
  final Color badgeYellowText;
  final Color badgeContrastYellowText;
  final Color badgeWhiteText;

  //Badges Border
  final Color badgeBorderGreen;
  final Color badgeGreenContrast;
  final Color badgeSurfaceYellowContrast;
  final Color badgetextYellowContrast;
  final Color badgeBorderYellow;
  final Color badgeTextRedContrast;
  final Color badgeBorderRed;
  final Color badgeBorderGrey;
  final Color badgeSurfaceBlueContrast;
  final Color badgeTextBlueContrast;
  final Color badgeBorderBlue;
  final Color badgeSurfaceRedContrast;
  final Color badgeTextGrey;
  final Color badgeSurfaceBlue;
  final Color badgeTextWhite;
  final Color badgeIconGrey;
  final Color badgeTurquoiseContrastSurface;
  final Color badgeTurquoiseBorder;
  final Color badgeSurfaceOrangeContrast;
  final Color badgeBorderOrange;
  final Color badgeIconTurquoise;

  // Buttons
  final Color buttonPrimaryBg;
  final Color buttonPrimaryBgHover;
  final Color buttonSecondaryBg;
  final Color buttonSecondaryBgHover;
  final Color buttonPrimaryDestructiveBg;
  final Color buttonPrimaryDestructiveBgHover;
  final Color buttonSecondaryDestructiveBg;
  final Color buttonSecondaryDestructiveBgHover;
  final Color buttonDisabledBg;
  final Color buttonComplementaryPrimaryBgHover;
  final Color buttonComplementarySecondaryBgHover;

  // Navigation controls
  final Color navigationControlsBgPrimary;
  final Color navigationControlsActionBg;

  // Button Texts
  final Color buttonPrimaryText;
  final Color buttonSecondaryText;
  final Color buttonSecondaryTextHover;
  final Color buttonTertiaryText;
  final Color buttonTertiaryTextHover;
  final Color buttonSecondaryDestructiveText;
  final Color buttonSecondaryDestructiveTextHover;
  final Color buttonTertiaryDestructiveText;
  final Color buttonTertiaryDestructiveTextHover;
  final Color buttonComplementarySecondaryText;
  final Color buttonComplementarySecondaryTextHover;
  final Color buttonComplementaryTertiaryText;
  final Color buttonComplementaryTertiaryTextHover;
  final Color buttonDisabledText;

  // Button Icons
  final Color buttonIconPrimary;
  final Color buttonIconPrimaryHover;
  final Color buttonIconSecondary;
  final Color buttonIconSecondaryHover;
  final Color buttonIconTertiary;
  final Color buttonIconTertiaryHover;
  final Color buttonIconDisabled;
  final Color buttonIconComplementarySecondary;
  final Color buttonIconComplementarySecondaryHover;
  final Color buttonIconComplementaryTertiary;
  final Color buttonIconComplementaryTertiaryHover;
  final Color buttonIconNegativeSecondary;
  final Color buttonIconNegativeSecondaryHover;
  final Color buttonIconNegativeTertiary;
  final Color buttonIconNegativeTertiaryHover;

  //icons
  final Color iconBrand;
  final Color iconComplementary;
  final Color iconNeutralPrimary;
  final Color iconNeutralSecondary;
  final Color iconNeutralTertiary;
  final Color iconRed;
  final Color iconGreen;
  final Color iconInfo;
  final Color iconSuccess;

  final Color illustrationSurface;
  final Color illustrationGreenContrast;
  final Color illustrationGreyNeutral;
  final Color illustrationGreyContrast;
  final Color illustrationGreyLight;

  // Others
  final List<Color> brandAngularGradient;
  final List<Color> neutralAngularGradient;

  final Color textSelected;
  final Color textActive;
  final Color complementary950;

  @override
  CopelColors copyWith({
    Color? primaryAction,
    Color? primaryActionHover,
    Color? secondaryAction,
    Color? secondaryActionHover,
    Color? tertiaryAction,
    Color? tertiaryActionHover,
    Color? complementaryAction,
    Color? complementaryActionHover,
    Color? brand900,
    Color? complementary50,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? brandText,
    Color? complementaryText,
    Color? borderNeutral,
    Color? borderLight,
    Color? borderHover,
    Color? borderFilled,
    Color? borderSelected,
    Color? borderError,
    Color? borderSuccess,
    Color? selectionStrokeDefault,
    Color? selectionStrokeError,
    Color? selectionFillActive,
    Color? selectionFillDefault,
    Color? selectionIconDisabled,
    Color? selectionFillButtonGroup,
    Color? selectionFillDisabled,
    Color? pageSurface,
    Color? lightBrandSurface,
    Color? brandSurface,
    Color? brandHoverSurface,
    Color? successLightSurface,
    Color? successSurface,
    Color? successHoverSurface,
    Color? lightComplementarySurface,
    Color? complementarySurface,
    Color? complementaryHoverSurface,
    Color? lightAlertSurface,
    Color? alertSurface,
    Color? alertHoverSurface,
    Color? lightNegativeSurface,
    Color? lightHoverNegativeSurface,
    Color? negativeSurface,
    Color? negativeHoverSurface,
    Color? lightInfoSurface,
    Color? infoSurface,
    Color? infoHoverSurface,
    Color? fieldDisabledSurface,
    Color? fieldHover,
    Color? greySurface,
    Color? greyHoverSurface,
    Color? successPrimary,
    Color? successText,
    Color? alertPrimary,
    Color? alertText,
    Color? negativePrimary,
    Color? negativeText,
    Color? infoPrimary,
    Color? infoText,
    Color? transparentSurface,
    Color? badgeGreenLightSurface,
    Color? badgeOrangeLightSurface,
    Color? badgeRedLightSurface,
    Color? badgeGreyLightSurface,
    Color? badgeGreyContrastSurface,
    Color? badgeBlueLightSurface,
    Color? badgeGreenSurface,
    Color? badgeOrangeSurface,
    Color? badgeRedSurface,
    Color? badgeRedContrastSurface,
    Color? badgeGreySurface,
    Color? badgeGreyIcon,
    Color? badgeRedIcon,
    Color? badgeGreyText,
    Color? badgeGreyDisabledText,
    Color? badgeYellowSurface,
    Color? badgeYellowContrastSurface,
    Color? badgeBlueSurface,
    Color? badgeContrastGreenText,
    Color? badgeGreenText,
    Color? badgeContrastOrangeText,
    Color? badgeGreenContrast,
    Color? badgeOrangeText,
    Color? badgeContrastRedText,
    Color? badgeRedText,
    Color? badgeContrastBlueText,
    Color? badgeBlueText,
    Color? badgeYellowText,
    Color? badgeContrastYellowText,
    Color? badgeWhiteText,
    Color? buttonPrimaryBg,
    Color? buttonPrimaryBgHover,
    Color? buttonSecondaryBg,
    Color? buttonSecondaryBgHover,
    Color? buttonPrimaryDestructiveBg,
    Color? buttonPrimaryDestructiveBgHover,
    Color? buttonSecondaryDestructiveBg,
    Color? buttonSecondaryDestructiveBgHover,
    Color? buttonDisabledBg,
    Color? buttonComplementaryPrimaryBgHover,
    Color? buttonComplementarySecondaryBgHover,
    Color? navigationControlsBgPrimary,
    Color? navigationControlsActionBg,
    Color? buttonPrimaryText,
    Color? buttonSecondaryText,
    Color? buttonSecondaryTextHover,
    Color? buttonTertiaryText,
    Color? buttonTertiaryTextHover,
    Color? buttonSecondaryDestructiveText,
    Color? buttonSecondaryDestructiveTextHover,
    Color? buttonTertiaryDestructiveText,
    Color? buttonTertiaryDestructiveTextHover,
    Color? buttonComplementarySecondaryText,
    Color? buttonComplementarySecondaryTextHover,
    Color? buttonComplementaryTertiaryText,
    Color? buttonComplementaryTertiaryTextHover,
    Color? buttonDisabledText,
    Color? buttonIconPrimary,
    Color? buttonIconPrimaryHover,
    Color? buttonIconSecondary,
    Color? buttonIconSecondaryHover,
    Color? buttonIconTertiary,
    Color? buttonIconTertiaryHover,
    Color? buttonIconDisabled,
    Color? buttonIconComplementarySecondary,
    Color? buttonIconComplementarySecondaryHover,
    Color? buttonIconComplementaryTertiary,
    Color? buttonIconComplementaryTertiaryHover,
    Color? buttonIconNegativeSecondary,
    Color? buttonIconNegativeSecondaryHover,
    Color? buttonIconNegativeTertiary,
    Color? buttonIconNegativeTertiaryHover,
    Color? iconBrand,
    Color? iconComplementary,
    Color? iconNeutralPrimary,
    Color? iconNeutralSecondary,
    Color? iconNeutralTertiary,
    Color? iconRed,
    Color? iconGreen,
    Color? iconInfo,
    Color? iconSuccess,
    List<Color>? brandAngularGradient,
    List<Color>? neutralAngularGradient,
    Color? backgroundActive,
    Color? backgroundSelected,
    Color? textActive,
    Color? textSelected,
    Color? fieldSurface,
    Color? illustrationSurface,
    Color? illustrationGreenContrast,
    Color? illustrationGreyNeutral,
    Color? illustrationGreyContrast,
    Color? illustrationGreyLight,
    Color? badgeGreenContrastSurface,
    Color? badgeBlueContrastSurface,
    Color? badgeBorderGreen,
    Color? badgeSurfaceYellowContrast,
    Color? badgetextYellowContrast,
    Color? badgeBorderYellow,
    Color? badgeTextRedContrast,
    Color? badgeBorderRed,
    Color? badgeBorderGrey,
    Color? badgeSurfaceBlueContrast,
    Color? badgeTextBlueContrast,
    Color? badgeBorderBlue,
    Color? badgeSurfaceRedContrast,
    Color? badgeTextGrey,
    Color? badgeSurfaceBlue,
    Color? badgeTextWhite,
    Color? badgeIconGrey,
    Color? badgeTurquoiseContrastSurface,
    Color? textTurquoiseContrast,
    Color? badgeTurquoiseBorder,
    Color? badgeSurfaceOrangeContrast,
    Color? textOrangeContrast,
    Color? badgeBorderOrange,
    Color? badgeIconTurquoise,
    Color? complementary950,
  }) {
    return CopelColors(
      primaryAction: primaryAction ?? this.primaryAction,
      primaryActionHover: primaryActionHover ?? this.primaryActionHover,
      secondaryAction: secondaryAction ?? this.secondaryAction,
      secondaryActionHover: secondaryActionHover ?? this.secondaryActionHover,
      tertiaryAction: tertiaryAction ?? this.tertiaryAction,
      tertiaryActionHover: tertiaryActionHover ?? this.tertiaryActionHover,
      complementaryAction: complementaryAction ?? this.complementaryAction,
      complementaryActionHover:
          complementaryActionHover ?? this.complementaryActionHover,
      brand900: brand900 ?? this.brand900,
      complementary50: complementary50 ?? this.complementary50,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      brandText: brandText ?? this.brandText,
      complementaryText: complementaryText ?? this.complementaryText,
      borderNeutral: borderNeutral ?? this.borderNeutral,
      borderLight: borderLight ?? this.borderLight,
      borderHover: borderHover ?? this.borderHover,
      borderFilled: borderFilled ?? this.borderFilled,
      borderSelected: borderSelected ?? this.borderSelected,
      borderError: borderError ?? this.borderError,
      borderSuccess: borderSuccess ?? this.borderSuccess,
      selectionStrokeDefault:
          selectionStrokeDefault ?? this.selectionStrokeDefault,
      selectionStrokeError: selectionStrokeError ?? this.selectionStrokeError,
      selectionFillActive: selectionFillActive ?? this.selectionFillActive,
      selectionFillDefault: selectionFillDefault ?? this.selectionFillDefault,
      selectionIconDisabled:
          selectionIconDisabled ?? this.selectionIconDisabled,
      selectionFillButtonGroup:
          selectionFillButtonGroup ?? this.selectionFillButtonGroup,
      selectionFillDisabled:
          selectionFillDisabled ?? this.selectionFillDisabled,
      pageSurface: pageSurface ?? this.pageSurface,
      lightBrandSurface: lightBrandSurface ?? this.lightBrandSurface,
      brandSurface: brandSurface ?? this.brandSurface,
      brandHoverSurface: brandHoverSurface ?? this.brandHoverSurface,
      successLightSurface: successLightSurface ?? this.successLightSurface,
      successSurface: successSurface ?? this.successSurface,
      successHoverSurface: successHoverSurface ?? this.successHoverSurface,
      lightComplementarySurface:
          lightComplementarySurface ?? this.lightComplementarySurface,
      complementarySurface: complementarySurface ?? this.complementarySurface,
      complementaryHoverSurface:
          complementaryHoverSurface ?? this.complementaryHoverSurface,
      lightAlertSurface: lightAlertSurface ?? this.lightAlertSurface,
      alertSurface: alertSurface ?? this.alertSurface,
      alertHoverSurface: alertHoverSurface ?? this.alertHoverSurface,
      lightNegativeSurface: lightNegativeSurface ?? this.lightNegativeSurface,
      lightHoverNegativeSurface:
          lightHoverNegativeSurface ?? this.lightHoverNegativeSurface,
      negativeSurface: negativeSurface ?? this.negativeSurface,
      negativeHoverSurface: negativeHoverSurface ?? this.negativeHoverSurface,
      lightInfoSurface: lightInfoSurface ?? this.lightInfoSurface,
      infoSurface: infoSurface ?? this.infoSurface,
      infoHoverSurface: infoHoverSurface ?? this.infoHoverSurface,
      fieldDisabledSurface: fieldDisabledSurface ?? this.fieldDisabledSurface,
      fieldHover: fieldHover ?? this.fieldHover,
      greySurface: greySurface ?? this.greySurface,
      greyHoverSurface: greyHoverSurface ?? this.greyHoverSurface,
      successPrimary: successPrimary ?? this.successPrimary,
      successText: successText ?? this.successText,
      alertPrimary: alertPrimary ?? this.alertPrimary,
      alertText: alertText ?? this.alertText,
      negativePrimary: negativePrimary ?? this.negativePrimary,
      negativeText: negativeText ?? this.negativeText,
      infoPrimary: infoPrimary ?? this.infoPrimary,
      infoText: infoText ?? this.infoText,
      transparentSurface: transparentSurface ?? this.transparentSurface,
      badgeGreenLightSurface:
          badgeGreenLightSurface ?? this.badgeGreenLightSurface,
      badgeOrangeLightSurface:
          badgeOrangeLightSurface ?? this.badgeOrangeLightSurface,
      badgeRedLightSurface: badgeRedLightSurface ?? this.badgeRedLightSurface,
      badgeGreyLightSurface:
          badgeGreyLightSurface ?? this.badgeGreyLightSurface,
      badgeGreyContrastSurface:
          badgeGreyContrastSurface ?? this.badgeGreyContrastSurface,
      badgeBlueLightSurface:
          badgeBlueLightSurface ?? this.badgeBlueLightSurface,
      badgeGreenSurface: badgeGreenSurface ?? this.badgeGreenSurface,
      badgeOrangeSurface: badgeOrangeSurface ?? this.badgeOrangeSurface,
      badgeRedSurface: badgeRedSurface ?? this.badgeRedSurface,
      badgeRedContrastSurface:
          badgeRedContrastSurface ?? this.badgeRedContrastSurface,
      badgeGreySurface: badgeGreySurface ?? this.badgeGreySurface,
      badgeGreyIcon: badgeGreyIcon ?? this.badgeGreyIcon,
      badgeRedIcon: badgeRedIcon ?? this.badgeRedIcon,
      badgeGreyText: badgeGreyText ?? this.badgeGreyText,
      badgeGreyDisabledText:
          badgeGreyDisabledText ?? this.badgeGreyDisabledText,
      badgeYellowSurface: badgeYellowSurface ?? this.badgeYellowSurface,
      badgeYellowContrastSurface:
          badgeYellowContrastSurface ?? this.badgeYellowContrastSurface,
      badgeBlueSurface: badgeBlueSurface ?? this.badgeBlueSurface,
      badgeContrastGreenText:
          badgeContrastGreenText ?? this.badgeContrastGreenText,
      badgeGreenText: badgeGreenText ?? this.badgeGreenText,
      badgeContrastOrangeText:
          badgeContrastOrangeText ?? this.badgeContrastOrangeText,
      badgeOrangeText: badgeOrangeText ?? this.badgeOrangeText,
      badgeContrastRedText: badgeContrastRedText ?? this.badgeContrastRedText,
      badgeRedText: badgeRedText ?? this.badgeRedText,
      badgeContrastBlueText:
          badgeContrastBlueText ?? this.badgeContrastBlueText,
      badgeBlueText: badgeBlueText ?? this.badgeBlueText,
      badgeYellowText: badgeYellowText ?? this.badgeYellowText,
      badgeContrastYellowText:
          badgeContrastYellowText ?? this.badgeContrastYellowText,
      badgeWhiteText: badgeWhiteText ?? this.badgeWhiteText,
      buttonPrimaryBg: buttonPrimaryBg ?? this.buttonPrimaryBg,
      buttonPrimaryBgHover: buttonPrimaryBgHover ?? this.buttonPrimaryBgHover,
      buttonSecondaryBg: buttonSecondaryBg ?? this.buttonSecondaryBg,
      buttonSecondaryBgHover:
          buttonSecondaryBgHover ?? this.buttonSecondaryBgHover,
      buttonPrimaryDestructiveBg:
          buttonPrimaryDestructiveBg ?? this.buttonPrimaryDestructiveBg,
      buttonPrimaryDestructiveBgHover:
          buttonPrimaryDestructiveBgHover ??
          this.buttonPrimaryDestructiveBgHover,
      buttonSecondaryDestructiveBg:
          buttonSecondaryDestructiveBg ?? this.buttonSecondaryDestructiveBg,
      buttonSecondaryDestructiveBgHover:
          buttonSecondaryDestructiveBgHover ??
          this.buttonSecondaryDestructiveBgHover,
      buttonDisabledBg: buttonDisabledBg ?? this.buttonDisabledBg,
      buttonComplementaryPrimaryBgHover:
          buttonComplementaryPrimaryBgHover ??
          this.buttonComplementaryPrimaryBgHover,
      buttonComplementarySecondaryBgHover:
          buttonComplementarySecondaryBgHover ??
          this.buttonComplementarySecondaryBgHover,
      navigationControlsBgPrimary:
          navigationControlsBgPrimary ?? this.navigationControlsBgPrimary,
      navigationControlsActionBg:
          navigationControlsActionBg ?? this.navigationControlsActionBg,
      buttonPrimaryText: buttonPrimaryText ?? this.buttonPrimaryText,
      buttonSecondaryText: buttonSecondaryText ?? this.buttonSecondaryText,
      buttonSecondaryTextHover:
          buttonSecondaryTextHover ?? this.buttonSecondaryTextHover,
      buttonTertiaryText: buttonTertiaryText ?? this.buttonTertiaryText,
      buttonTertiaryTextHover:
          buttonTertiaryTextHover ?? this.buttonTertiaryTextHover,
      buttonSecondaryDestructiveText:
          buttonSecondaryDestructiveText ?? this.buttonSecondaryDestructiveText,
      buttonSecondaryDestructiveTextHover:
          buttonSecondaryDestructiveTextHover ??
          this.buttonSecondaryDestructiveTextHover,
      buttonTertiaryDestructiveText:
          buttonTertiaryDestructiveText ?? this.buttonTertiaryDestructiveText,
      buttonTertiaryDestructiveTextHover:
          buttonTertiaryDestructiveTextHover ??
          this.buttonTertiaryDestructiveTextHover,
      buttonComplementarySecondaryText:
          buttonComplementarySecondaryText ??
          this.buttonComplementarySecondaryText,
      buttonComplementarySecondaryTextHover:
          buttonComplementarySecondaryTextHover ??
          this.buttonComplementarySecondaryTextHover,
      buttonComplementaryTertiaryText:
          buttonComplementaryTertiaryText ??
          this.buttonComplementaryTertiaryText,
      buttonComplementaryTertiaryTextHover:
          buttonComplementaryTertiaryTextHover ??
          this.buttonComplementaryTertiaryTextHover,
      buttonDisabledText: buttonDisabledText ?? this.buttonDisabledText,
      buttonIconPrimary: buttonIconPrimary ?? this.buttonIconPrimary,
      buttonIconPrimaryHover:
          buttonIconPrimaryHover ?? this.buttonIconPrimaryHover,
      buttonIconSecondary: buttonIconSecondary ?? this.buttonIconSecondary,
      buttonIconSecondaryHover:
          buttonIconSecondaryHover ?? this.buttonIconSecondaryHover,
      buttonIconTertiary: buttonIconTertiary ?? this.buttonIconTertiary,
      buttonIconTertiaryHover:
          buttonIconTertiaryHover ?? this.buttonIconTertiaryHover,
      buttonIconDisabled: buttonIconDisabled ?? this.buttonIconDisabled,
      buttonIconComplementarySecondary:
          buttonIconComplementarySecondary ??
          this.buttonIconComplementarySecondary,
      buttonIconComplementarySecondaryHover:
          buttonIconComplementarySecondaryHover ??
          this.buttonIconComplementarySecondaryHover,
      buttonIconComplementaryTertiary:
          buttonIconComplementaryTertiary ??
          this.buttonIconComplementaryTertiary,
      buttonIconComplementaryTertiaryHover:
          buttonIconComplementaryTertiaryHover ??
          this.buttonIconComplementaryTertiaryHover,
      buttonIconNegativeSecondary:
          buttonIconNegativeSecondary ?? this.buttonIconNegativeSecondary,
      buttonIconNegativeSecondaryHover:
          buttonIconNegativeSecondaryHover ??
          this.buttonIconNegativeSecondaryHover,
      buttonIconNegativeTertiary:
          buttonIconNegativeTertiary ?? this.buttonIconNegativeTertiary,
      buttonIconNegativeTertiaryHover:
          buttonIconNegativeTertiaryHover ??
          this.buttonIconNegativeTertiaryHover,
      iconBrand: iconBrand ?? this.iconBrand,
      iconComplementary: iconComplementary ?? this.iconComplementary,
      iconNeutralPrimary: iconNeutralPrimary ?? this.iconNeutralPrimary,
      iconNeutralSecondary: iconNeutralSecondary ?? this.iconNeutralSecondary,
      iconNeutralTertiary: iconNeutralTertiary ?? this.iconNeutralTertiary,
      iconRed: iconRed ?? this.iconRed,
      iconGreen: iconGreen ?? this.iconGreen,
      iconInfo: iconInfo ?? this.iconInfo,
      iconSuccess: iconSuccess ?? this.iconSuccess,
      brandAngularGradient: brandAngularGradient ?? this.brandAngularGradient,
      neutralAngularGradient:
          neutralAngularGradient ?? this.neutralAngularGradient,
      backgroundActive: backgroundActive ?? this.backgroundActive,
      backgroundSelected: backgroundSelected ?? this.backgroundSelected,
      textSelected: textSelected ?? this.textSelected,
      textActive: textActive ?? this.textActive,
      fieldSurface: fieldSurface ?? this.fieldSurface,
      illustrationSurface: illustrationSurface ?? this.illustrationSurface,
      illustrationGreenContrast:
          illustrationGreenContrast ?? this.illustrationGreenContrast,
      illustrationGreyNeutral:
          illustrationGreyNeutral ?? this.illustrationGreyNeutral,
      illustrationGreyContrast:
          illustrationGreyContrast ?? this.illustrationGreyContrast,
      illustrationGreyLight:
          illustrationGreyLight ?? this.illustrationGreyLight,
      badgeGreenContrastSurface:
          badgeGreenContrastSurface ?? this.badgeGreenContrastSurface,
      badgeBlueContrastSurface:
          badgeBlueContrastSurface ?? this.badgeBlueContrastSurface,
      badgeBorderGreen: badgeBorderGreen ?? this.badgeBorderGreen,
      badgeGreenContrast: badgeGreenContrast ?? this.badgeGreenContrast,
      badgeSurfaceYellowContrast:
          badgeSurfaceYellowContrast ?? this.badgeSurfaceYellowContrast,
      badgetextYellowContrast:
          badgetextYellowContrast ?? this.badgetextYellowContrast,
      badgeBorderYellow: badgeBorderYellow ?? this.badgeBorderYellow,
      badgeTextRedContrast: badgeTextRedContrast ?? this.badgeTextRedContrast,
      badgeBorderRed: badgeBorderRed ?? this.badgeBorderRed,
      badgeBorderGrey: badgeBorderGrey ?? this.badgeBorderGrey,
      badgeSurfaceBlueContrast:
          badgeSurfaceBlueContrast ?? this.badgeSurfaceBlueContrast,
      badgeTextBlueContrast:
          badgeTextBlueContrast ?? this.badgeTextBlueContrast,
      badgeBorderBlue: badgeBorderBlue ?? this.badgeBorderBlue,
      badgeSurfaceRedContrast:
          badgeSurfaceRedContrast ?? this.badgeSurfaceRedContrast,
      badgeTextGrey: badgeTextGrey ?? this.badgeTextGrey,
      badgeSurfaceBlue: badgeSurfaceBlue ?? this.badgeSurfaceBlue,
      badgeTextWhite: badgeTextWhite ?? this.badgeTextWhite,
      badgeIconGrey: badgeIconGrey ?? this.badgeIconGrey,
      badgeTurquoiseContrastSurface:
          badgeTurquoiseContrastSurface ?? this.badgeTurquoiseContrastSurface,
      textTurquoiseContrast:
          textTurquoiseContrast ?? this.textTurquoiseContrast,
      badgeTurquoiseBorder: badgeTurquoiseBorder ?? this.badgeTurquoiseBorder,
      badgeSurfaceOrangeContrast:
          badgeSurfaceOrangeContrast ?? this.badgeSurfaceOrangeContrast,
      textOrangeContrast: textOrangeContrast ?? this.textOrangeContrast,
      badgeBorderOrange: badgeBorderOrange ?? this.badgeBorderOrange,
      badgeIconTurquoise: badgeIconTurquoise ?? this.badgeIconTurquoise,
      complementary950: complementary950 ?? this.complementary950,
    );
  }

  @override
  CopelColors lerp(ThemeExtension<CopelColors>? other, double t) {
    if (other is! CopelColors) return this;
    return CopelColors(
      primaryAction:
          Color.lerp(primaryAction, other.primaryAction, t) ?? primaryAction,
      primaryActionHover:
          Color.lerp(primaryActionHover, other.primaryActionHover, t) ??
          primaryActionHover,
      secondaryAction:
          Color.lerp(secondaryAction, other.secondaryAction, t) ??
          secondaryAction,
      secondaryActionHover:
          Color.lerp(secondaryActionHover, other.secondaryActionHover, t) ??
          secondaryActionHover,
      tertiaryAction:
          Color.lerp(tertiaryAction, other.tertiaryAction, t) ?? tertiaryAction,
      tertiaryActionHover:
          Color.lerp(tertiaryActionHover, other.tertiaryActionHover, t) ??
          tertiaryActionHover,
      complementaryAction:
          Color.lerp(complementaryAction, other.complementaryAction, t) ??
          complementaryAction,
      complementaryActionHover:
          Color.lerp(
            complementaryActionHover,
            other.complementaryActionHover,
            t,
          ) ??
          complementaryActionHover,
      brand900: Color.lerp(brand900, other.brand900, t) ?? brand900,
      complementary50:
          Color.lerp(complementary50, other.complementary50, t) ??
          complementary50,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      textTertiary:
          Color.lerp(textTertiary, other.textTertiary, t) ?? textTertiary,
      textDisabled:
          Color.lerp(textDisabled, other.textDisabled, t) ?? textDisabled,
      brandText: Color.lerp(brandText, other.brandText, t) ?? brandText,
      complementaryText:
          Color.lerp(complementaryText, other.complementaryText, t) ??
          complementaryText,
      borderNeutral:
          Color.lerp(borderNeutral, other.borderNeutral, t) ?? borderNeutral,

      borderLight: Color.lerp(borderLight, other.borderLight, t) ?? borderLight,

      borderFilled:
          Color.lerp(borderFilled, other.borderFilled, t) ?? borderFilled,
      borderSelected:
          Color.lerp(borderSelected, other.borderSelected, t) ?? borderSelected,
      borderError: Color.lerp(borderError, other.borderError, t) ?? borderError,
      borderSuccess:
          Color.lerp(borderSuccess, other.borderSuccess, t) ?? borderSuccess,
      selectionStrokeDefault:
          Color.lerp(selectionStrokeDefault, other.selectionStrokeDefault, t) ??
          selectionStrokeDefault,
      selectionStrokeError:
          Color.lerp(selectionStrokeError, other.selectionStrokeError, t) ??
          selectionStrokeError,
      selectionFillActive:
          Color.lerp(selectionFillActive, other.selectionFillActive, t) ??
          selectionFillActive,
      selectionIconDisabled:
          Color.lerp(selectionIconDisabled, other.selectionIconDisabled, t) ??
          selectionIconDisabled,
      selectionFillDisabled:
          Color.lerp(selectionFillDisabled, other.selectionFillDisabled, t) ??
          selectionFillDisabled,
      pageSurface: Color.lerp(pageSurface, other.pageSurface, t) ?? pageSurface,
      brandSurface:
          Color.lerp(brandSurface, other.brandSurface, t) ?? brandSurface,
      complementarySurface:
          Color.lerp(complementarySurface, other.complementarySurface, t) ??
          complementarySurface,
      successSurface:
          Color.lerp(successSurface, other.successSurface, t) ?? successSurface,
      alertSurface:
          Color.lerp(alertSurface, other.alertSurface, t) ?? alertSurface,
      negativeSurface:
          Color.lerp(negativeSurface, other.negativeSurface, t) ??
          negativeSurface,
      infoSurface: Color.lerp(infoSurface, other.infoSurface, t) ?? infoSurface,
      fieldDisabledSurface:
          Color.lerp(fieldDisabledSurface, other.fieldDisabledSurface, t) ??
          fieldDisabledSurface,
      successPrimary:
          Color.lerp(successPrimary, other.successPrimary, t) ?? successPrimary,
      successText: Color.lerp(successText, other.successText, t) ?? successText,
      alertPrimary:
          Color.lerp(alertPrimary, other.alertPrimary, t) ?? alertPrimary,
      alertText: Color.lerp(alertText, other.alertText, t) ?? alertText,
      negativePrimary:
          Color.lerp(negativePrimary, other.negativePrimary, t) ??
          negativePrimary,
      negativeText:
          Color.lerp(negativeText, other.negativeText, t) ?? negativeText,
      infoPrimary: Color.lerp(infoPrimary, other.infoPrimary, t) ?? infoPrimary,
      infoText: Color.lerp(infoText, other.infoText, t) ?? infoText,
      transparentSurface:
          Color.lerp(transparentSurface, other.transparentSurface, t) ??
          transparentSurface,

      selectionFillDefault: Color.lerp(
        selectionFillDefault,
        other.selectionFillDefault,
        t,
      )!,

      selectionFillButtonGroup: Color.lerp(
        selectionFillButtonGroup,
        other.selectionFillButtonGroup,
        t,
      )!,

      successLightSurface: Color.lerp(
        successLightSurface,
        other.successLightSurface,
        t,
      )!,

      lightComplementarySurface: Color.lerp(
        lightComplementarySurface,
        other.lightComplementarySurface,
        t,
      )!,

      complementaryHoverSurface: Color.lerp(
        complementaryHoverSurface,
        other.complementaryHoverSurface,
        t,
      )!,
      lightAlertSurface: Color.lerp(
        lightAlertSurface,
        other.lightAlertSurface,
        t,
      )!,

      lightNegativeSurface: Color.lerp(
        lightNegativeSurface,
        other.lightNegativeSurface,
        t,
      )!,
      lightHoverNegativeSurface: Color.lerp(
        lightHoverNegativeSurface,
        other.lightHoverNegativeSurface,
        t,
      )!,

      lightInfoSurface: Color.lerp(
        lightInfoSurface,
        other.lightInfoSurface,
        t,
      )!,

      fieldHover: Color.lerp(fieldHover, other.fieldHover, t)!,
      greySurface: Color.lerp(greySurface, other.greySurface, t)!,
      greyHoverSurface: Color.lerp(
        greyHoverSurface,
        other.greyHoverSurface,
        t,
      )!,

      badgeGreenLightSurface: Color.lerp(
        badgeGreenLightSurface,
        other.badgeGreenLightSurface,
        t,
      )!,
      badgeOrangeLightSurface: Color.lerp(
        badgeOrangeLightSurface,
        other.badgeOrangeLightSurface,
        t,
      )!,
      badgeRedLightSurface: Color.lerp(
        badgeRedLightSurface,
        other.badgeRedLightSurface,
        t,
      )!,
      badgeGreyLightSurface: Color.lerp(
        badgeGreyLightSurface,
        other.badgeGreyLightSurface,
        t,
      )!,
      badgeGreyContrastSurface: Color.lerp(
        badgeGreyContrastSurface,
        other.badgeGreyContrastSurface,
        t,
      )!,
      badgeBlueLightSurface: Color.lerp(
        badgeBlueLightSurface,
        other.badgeBlueLightSurface,
        t,
      )!,
      badgeGreenSurface: Color.lerp(
        badgeGreenSurface,
        other.badgeGreenSurface,
        t,
      )!,
      badgeOrangeSurface: Color.lerp(
        badgeOrangeSurface,
        other.badgeOrangeSurface,
        t,
      )!,
      badgeRedSurface: Color.lerp(badgeRedSurface, other.badgeRedSurface, t)!,
      badgeRedContrastSurface: Color.lerp(
        badgeRedContrastSurface,
        other.badgeRedContrastSurface,
        t,
      )!,
      badgeGreySurface: Color.lerp(
        badgeGreySurface,
        other.badgeGreySurface,
        t,
      )!,
      badgeGreyIcon: Color.lerp(badgeGreyIcon, other.badgeGreyIcon, t)!,
      badgeRedIcon: Color.lerp(badgeRedIcon, other.badgeRedIcon, t)!,
      badgeGreyText: Color.lerp(badgeGreyText, other.badgeGreyText, t)!,
      badgeGreyDisabledText: Color.lerp(
        badgeGreyDisabledText,
        other.badgeGreyDisabledText,
        t,
      )!,
      badgeYellowSurface: Color.lerp(
        badgeYellowSurface,
        other.badgeYellowSurface,
        t,
      )!,
      badgeYellowContrastSurface: Color.lerp(
        badgeYellowContrastSurface,
        other.badgeYellowContrastSurface,
        t,
      )!,
      badgeBlueSurface: Color.lerp(
        badgeBlueSurface,
        other.badgeBlueSurface,
        t,
      )!,
      badgeContrastGreenText: Color.lerp(
        badgeContrastGreenText,
        other.badgeContrastGreenText,
        t,
      )!,
      badgeGreenText: Color.lerp(badgeGreenText, other.badgeGreenText, t)!,
      badgeContrastOrangeText: Color.lerp(
        badgeContrastOrangeText,
        other.badgeContrastOrangeText,
        t,
      )!,
      badgeOrangeText: Color.lerp(badgeOrangeText, other.badgeOrangeText, t)!,
      badgeContrastRedText: Color.lerp(
        badgeContrastRedText,
        other.badgeContrastRedText,
        t,
      )!,
      badgeRedText: Color.lerp(badgeRedText, other.badgeRedText, t)!,
      badgeContrastBlueText: Color.lerp(
        badgeContrastBlueText,
        other.badgeContrastBlueText,
        t,
      )!,
      badgeBlueText: Color.lerp(badgeBlueText, other.badgeBlueText, t)!,
      badgeYellowText: Color.lerp(badgeYellowText, other.badgeYellowText, t)!,
      badgeContrastYellowText: Color.lerp(
        badgeContrastYellowText,
        other.badgeContrastYellowText,
        t,
      )!,
      badgeWhiteText: Color.lerp(badgeWhiteText, other.badgeWhiteText, t)!,
      brandAngularGradient: lerpList(
        brandAngularGradient,
        other.brandAngularGradient,
        t,
      ),
      neutralAngularGradient: lerpList(
        neutralAngularGradient,
        other.neutralAngularGradient,
        t,
      ),
      buttonPrimaryBg: Color.lerp(buttonPrimaryBg, other.buttonPrimaryBg, t)!,
      buttonPrimaryBgHover: Color.lerp(
        buttonPrimaryBgHover,
        other.buttonPrimaryBgHover,
        t,
      )!,
      buttonSecondaryBg: Color.lerp(
        buttonSecondaryBg,
        other.buttonSecondaryBg,
        t,
      )!,
      buttonSecondaryBgHover: Color.lerp(
        buttonSecondaryBgHover,
        other.buttonSecondaryBgHover,
        t,
      )!,
      buttonPrimaryDestructiveBg: Color.lerp(
        buttonPrimaryDestructiveBg,
        other.buttonPrimaryDestructiveBg,
        t,
      )!,
      buttonPrimaryDestructiveBgHover: Color.lerp(
        buttonPrimaryDestructiveBgHover,
        other.buttonPrimaryDestructiveBgHover,
        t,
      )!,
      buttonSecondaryDestructiveBg: Color.lerp(
        buttonSecondaryDestructiveBg,
        other.buttonSecondaryDestructiveBg,
        t,
      )!,
      buttonSecondaryDestructiveBgHover: Color.lerp(
        buttonSecondaryDestructiveBgHover,
        other.buttonSecondaryDestructiveBgHover,
        t,
      )!,
      buttonDisabledBg: Color.lerp(
        buttonDisabledBg,
        other.buttonDisabledBg,
        t,
      )!,
      buttonComplementaryPrimaryBgHover: Color.lerp(
        buttonComplementaryPrimaryBgHover,
        other.buttonComplementaryPrimaryBgHover,
        t,
      )!,
      buttonComplementarySecondaryBgHover: Color.lerp(
        buttonComplementarySecondaryBgHover,
        other.buttonComplementarySecondaryBgHover,
        t,
      )!,
      navigationControlsBgPrimary: Color.lerp(
        navigationControlsBgPrimary,
        other.navigationControlsBgPrimary,
        t,
      )!,
      navigationControlsActionBg: Color.lerp(
        navigationControlsActionBg,
        other.navigationControlsActionBg,
        t,
      )!,
      buttonPrimaryText: Color.lerp(
        buttonPrimaryText,
        other.buttonPrimaryText,
        t,
      )!,
      buttonSecondaryText: Color.lerp(
        buttonSecondaryText,
        other.buttonSecondaryText,
        t,
      )!,
      buttonSecondaryTextHover: Color.lerp(
        buttonSecondaryTextHover,
        other.buttonSecondaryTextHover,
        t,
      )!,
      buttonTertiaryText: Color.lerp(
        buttonTertiaryText,
        other.buttonTertiaryText,
        t,
      )!,
      buttonTertiaryTextHover: Color.lerp(
        buttonTertiaryTextHover,
        other.buttonTertiaryTextHover,
        t,
      )!,
      buttonSecondaryDestructiveText: Color.lerp(
        buttonSecondaryDestructiveText,
        other.buttonSecondaryDestructiveText,
        t,
      )!,
      buttonSecondaryDestructiveTextHover: Color.lerp(
        buttonSecondaryDestructiveTextHover,
        other.buttonSecondaryDestructiveTextHover,
        t,
      )!,
      buttonTertiaryDestructiveText: Color.lerp(
        buttonTertiaryDestructiveText,
        other.buttonTertiaryDestructiveText,
        t,
      )!,
      buttonTertiaryDestructiveTextHover: Color.lerp(
        buttonTertiaryDestructiveTextHover,
        other.buttonTertiaryDestructiveTextHover,
        t,
      )!,
      buttonComplementarySecondaryText: Color.lerp(
        buttonComplementarySecondaryText,
        other.buttonComplementarySecondaryText,
        t,
      )!,
      buttonComplementarySecondaryTextHover: Color.lerp(
        buttonComplementarySecondaryTextHover,
        other.buttonComplementarySecondaryTextHover,
        t,
      )!,
      buttonComplementaryTertiaryText: Color.lerp(
        buttonComplementaryTertiaryText,
        other.buttonComplementaryTertiaryText,
        t,
      )!,
      buttonComplementaryTertiaryTextHover: Color.lerp(
        buttonComplementaryTertiaryTextHover,
        other.buttonComplementaryTertiaryTextHover,
        t,
      )!,
      buttonDisabledText: Color.lerp(
        buttonDisabledText,
        other.buttonDisabledText,
        t,
      )!,
      buttonIconPrimary: Color.lerp(
        buttonIconPrimary,
        other.buttonIconPrimary,
        t,
      )!,
      buttonIconPrimaryHover: Color.lerp(
        buttonIconPrimaryHover,
        other.buttonIconPrimaryHover,
        t,
      )!,
      buttonIconSecondary: Color.lerp(
        buttonIconSecondary,
        other.buttonIconSecondary,
        t,
      )!,
      buttonIconSecondaryHover: Color.lerp(
        buttonIconSecondaryHover,
        other.buttonIconSecondaryHover,
        t,
      )!,
      buttonIconTertiary: Color.lerp(
        buttonIconTertiary,
        other.buttonIconTertiary,
        t,
      )!,
      buttonIconTertiaryHover: Color.lerp(
        buttonIconTertiaryHover,
        other.buttonIconTertiaryHover,
        t,
      )!,
      buttonIconDisabled: Color.lerp(
        buttonIconDisabled,
        other.buttonIconDisabled,
        t,
      )!,
      buttonIconComplementarySecondary: Color.lerp(
        buttonIconComplementarySecondary,
        other.buttonIconComplementarySecondary,
        t,
      )!,
      buttonIconComplementarySecondaryHover: Color.lerp(
        buttonIconComplementarySecondaryHover,
        other.buttonIconComplementarySecondaryHover,
        t,
      )!,
      buttonIconComplementaryTertiary: Color.lerp(
        buttonIconComplementaryTertiary,
        other.buttonIconComplementaryTertiary,
        t,
      )!,
      buttonIconComplementaryTertiaryHover: Color.lerp(
        buttonIconComplementaryTertiaryHover,
        other.buttonIconComplementaryTertiaryHover,
        t,
      )!,
      buttonIconNegativeSecondary: Color.lerp(
        buttonIconNegativeSecondary,
        other.buttonIconNegativeSecondary,
        t,
      )!,
      buttonIconNegativeSecondaryHover: Color.lerp(
        buttonIconNegativeSecondaryHover,
        other.buttonIconNegativeSecondaryHover,
        t,
      )!,
      buttonIconNegativeTertiary: Color.lerp(
        buttonIconNegativeTertiary,
        other.buttonIconNegativeTertiary,
        t,
      )!,
      buttonIconNegativeTertiaryHover: Color.lerp(
        buttonIconNegativeTertiaryHover,
        other.buttonIconNegativeTertiaryHover,
        t,
      )!,
      iconBrand: Color.lerp(iconBrand, other.iconBrand, t)!,
      iconComplementary: Color.lerp(
        iconComplementary,
        other.iconComplementary,
        t,
      )!,
      iconNeutralPrimary: Color.lerp(
        iconNeutralPrimary,
        other.iconNeutralPrimary,
        t,
      )!,
      iconNeutralSecondary: Color.lerp(
        iconNeutralSecondary,
        other.iconNeutralSecondary,
        t,
      )!,
      iconNeutralTertiary: Color.lerp(
        iconNeutralTertiary,
        other.iconNeutralTertiary,
        t,
      )!,
      iconRed: Color.lerp(iconRed, other.iconRed, t)!,
      iconGreen: Color.lerp(iconGreen, other.iconGreen, t)!,
      iconInfo: Color.lerp(iconInfo, other.iconInfo, t)!,
      iconSuccess: Color.lerp(iconSuccess, other.iconSuccess, t)!,

      borderHover: Color.lerp(borderHover, other.borderHover, t)!,
      lightBrandSurface: Color.lerp(
        lightBrandSurface,
        other.lightBrandSurface,
        t,
      )!,
      brandHoverSurface: Color.lerp(
        brandHoverSurface,
        other.brandHoverSurface,
        t,
      )!,
      successHoverSurface: Color.lerp(
        successHoverSurface,
        other.successHoverSurface,
        t,
      )!,
      alertHoverSurface: Color.lerp(
        alertHoverSurface,
        other.alertHoverSurface,
        t,
      )!,
      negativeHoverSurface: Color.lerp(
        negativeHoverSurface,
        other.negativeHoverSurface,
        t,
      )!,
      infoHoverSurface: Color.lerp(
        infoHoverSurface,
        other.infoHoverSurface,
        t,
      )!,
      backgroundActive: Color.lerp(
        backgroundActive,
        other.backgroundActive,
        t,
      )!,
      backgroundSelected: Color.lerp(
        backgroundSelected,
        other.backgroundSelected,
        t,
      )!,
      textActive: Color.lerp(textActive, other.textActive, t)!,
      textSelected: Color.lerp(textSelected, other.textSelected, t)!,
      fieldSurface: Color.lerp(fieldSurface, other.fieldSurface, t)!,
      illustrationSurface: Color.lerp(
        illustrationSurface,
        other.illustrationSurface,
        t,
      )!,
      illustrationGreenContrast: Color.lerp(
        illustrationGreenContrast,
        other.illustrationGreenContrast,
        t,
      )!,
      illustrationGreyNeutral: Color.lerp(
        illustrationGreyNeutral,
        other.illustrationGreyNeutral,
        t,
      )!,
      illustrationGreyContrast: Color.lerp(
        illustrationGreyContrast,
        other.illustrationGreyContrast,
        t,
      )!,
      illustrationGreyLight: Color.lerp(
        illustrationGreyLight,
        other.illustrationGreyLight,
        t,
      )!,
      badgeGreenContrastSurface: Color.lerp(
        badgeGreenContrastSurface,
        other.badgeGreenContrastSurface,
        t,
      )!,
      badgeBlueContrastSurface: Color.lerp(
        badgeBlueContrastSurface,
        other.badgeBlueContrastSurface,
        t,
      )!,
      badgeBorderGreen: Color.lerp(
        badgeBorderGreen,
        other.badgeBorderGreen,
        t,
      )!,
      badgeGreenContrast: Color.lerp(
        badgeGreenContrast,
        other.badgeGreenContrast,
        t,
      )!,
      badgeSurfaceYellowContrast: Color.lerp(
        badgeSurfaceYellowContrast,
        other.badgeSurfaceYellowContrast,
        t,
      )!,
      badgetextYellowContrast: Color.lerp(
        badgetextYellowContrast,
        other.badgetextYellowContrast,
        t,
      )!,
      badgeBorderYellow: Color.lerp(
        badgeBorderYellow,
        other.badgeBorderYellow,
        t,
      )!,
      badgeTextRedContrast: Color.lerp(
        badgeTextRedContrast,
        other.badgeTextRedContrast,
        t,
      )!,
      badgeBorderRed: Color.lerp(badgeBorderRed, other.badgeBorderRed, t)!,
      badgeBorderGrey: Color.lerp(badgeBorderGrey, other.badgeBorderGrey, t)!,
      badgeSurfaceBlueContrast: Color.lerp(
        badgeSurfaceBlueContrast,
        other.badgeSurfaceBlueContrast,
        t,
      )!,
      badgeTextBlueContrast: Color.lerp(
        badgeTextBlueContrast,
        other.badgeTextBlueContrast,
        t,
      )!,
      badgeBorderBlue: Color.lerp(badgeBorderBlue, other.badgeBorderBlue, t)!,
      badgeSurfaceRedContrast: Color.lerp(
        badgeSurfaceRedContrast,
        other.badgeSurfaceRedContrast,
        t,
      )!,
      badgeTextGrey: Color.lerp(badgeTextGrey, other.badgeTextGrey, t)!,
      badgeSurfaceBlue: Color.lerp(
        badgeSurfaceBlue,
        other.badgeSurfaceBlue,
        t,
      )!,
      badgeTextWhite: Color.lerp(badgeTextWhite, other.badgeTextWhite, t)!,
      badgeIconGrey: Color.lerp(badgeIconGrey, other.badgeIconGrey, t)!,
      badgeTurquoiseContrastSurface: Color.lerp(
        badgeTurquoiseContrastSurface,
        other.badgeTurquoiseContrastSurface,
        t,
      )!,
      textTurquoiseContrast: Color.lerp(
        textTurquoiseContrast,
        other.textTurquoiseContrast,
        t,
      )!,
      badgeTurquoiseBorder: Color.lerp(
        badgeTurquoiseBorder,
        other.badgeTurquoiseBorder,
        t,
      )!,
      badgeSurfaceOrangeContrast: Color.lerp(
        badgeSurfaceOrangeContrast,
        other.badgeSurfaceOrangeContrast,
        t,
      )!,
      textOrangeContrast: Color.lerp(
        textOrangeContrast,
        other.textOrangeContrast,
        t,
      )!,
      badgeBorderOrange: Color.lerp(
        badgeBorderOrange,
        other.badgeBorderOrange,
        t,
      )!,
      badgeIconTurquoise: Color.lerp(
        badgeIconTurquoise,
        other.badgeIconTurquoise,
        t,
      )!,
      complementary950: Color.lerp(
        complementary950,
        other.complementary950,
        t,
      )!,
    );
  }
}

List<Color> lerpList(List<Color> a, List<Color> b, double t) {
  final int len = math.max(a.length, b.length);
  return List<Color>.generate(len, (i) {
    final ca = i < a.length ? a[i] : a.last;
    final cb = i < b.length ? b[i] : b.last;
    return Color.lerp(ca, cb, t)!;
  });
}
