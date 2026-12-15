import 'package:copel_ds/src/theme/copel_colors.dart';
import 'package:flutter/material.dart';

class CopelTheme {
  CopelTheme._();

  static const CopelColors light = CopelColors(
    primaryAction: LightThemeColors.primaryAction,
    primaryActionHover: LightThemeColors.primaryActionHover,
    secondaryAction: LightThemeColors.secondaryAction,
    secondaryActionHover: LightThemeColors.secondaryActionHover,
    tertiaryAction: LightThemeColors.tertiaryAction,
    tertiaryActionHover: LightThemeColors.tertiaryActionHover,
    complementaryAction: LightThemeColors.complementaryAction,
    complementaryActionHover: LightThemeColors.complementaryActionHover,
    brand900: GlobalColors.brand900,
    complementary50: GlobalColors.complementary50,
    textPrimary: LightThemeColors.textPrimary,
    textSecondary: LightThemeColors.textSecondary,
    textTertiary: LightThemeColors.textTertiary,
    textDisabled: LightThemeColors.textDisabled,
    brandText: LightThemeColors.textBrand,
    complementaryText: LightThemeColors.textComplementary,
    borderNeutral: LightThemeColors.borderNeutral,
    borderLight: LightThemeColors.borderLight,
    borderHover: LightThemeColors.borderHover,
    borderFilled: LightThemeColors.borderFilled,
    borderSelected: LightThemeColors.borderSelected,
    borderError: LightThemeColors.borderError,
    borderSuccess: LightThemeColors.borderSuccess,
    selectionStrokeDefault: LightThemeColors.selectionStrokeDefault,
    selectionStrokeError: LightThemeColors.selectionStrokeError,
    selectionFillActive: LightThemeColors.selectionFillActive,
    selectionIconDisabled: LightThemeColors.selectionIconDisabled,
    selectionFillDisabled: LightThemeColors.selectionFillDisabled,
    pageSurface: LightThemeColors.pageSurface,
    brandSurface: LightThemeColors.brandSurface,
    brandHoverSurface: LightThemeColors.brandHoverSurface,
    complementarySurface: LightThemeColors.complementarySurface,
    successSurface: LightThemeColors.successSurface,
    alertSurface: LightThemeColors.alertSurface,
    negativeSurface: LightThemeColors.negativeSurface,
    infoSurface: LightThemeColors.infoSurface,
    fieldDisabledSurface: LightThemeColors.fieldDisabledSurface,
    successPrimary: LightThemeColors.successPrimary,
    successText: LightThemeColors.successText,
    alertPrimary: LightThemeColors.alertPrimary,
    alertText: LightThemeColors.alertText,
    negativePrimary: LightThemeColors.negativePrimary,
    negativeText: LightThemeColors.negativeText,
    infoPrimary: LightThemeColors.infoPrimary,
    infoText: LightThemeColors.infoText,
    transparentSurface: LightThemeColors.transparentSurface,
    selectionFillDefault: LightThemeColors.selectionFillDefault,
    selectionFillButtonGroup: LightThemeColors.selectionFillButtonGroupActive,
    lightBrandSurface: LightThemeColors.brandLightSurface,
    successLightSurface: LightThemeColors.successLightSurface,
    successHoverSurface: LightThemeColors.successHoverSurface,
    lightComplementarySurface: LightThemeColors.complementaryLightSurface,
    complementaryHoverSurface: LightThemeColors.complementaryHoverSurface,
    lightAlertSurface: LightThemeColors.alertLightSurface,
    alertHoverSurface: LightThemeColors.alertHoverSurface,
    lightNegativeSurface: LightThemeColors.negativeLightSurface,
    lightHoverNegativeSurface: LightThemeColors.negativeLightHoverSurface,
    negativeHoverSurface: LightThemeColors.negativeHoverSurface,
    lightInfoSurface: LightThemeColors.infoLightSurface,
    infoHoverSurface: LightThemeColors.infoHoverSurface,
    fieldHover: LightThemeColors.fieldHoverSurface,
    greySurface: LightThemeColors.greySurface,
    greyHoverSurface: LightThemeColors.greyHoverSurface,
    badgeGreenLightSurface: LightThemeColors.badgeGreenLightSurface,
    badgeOrangeLightSurface: LightThemeColors.badgeOrangeLightSurface,
    badgeRedLightSurface: LightThemeColors.badgeRedLightSurface,
    badgeGreyLightSurface: LightThemeColors.badgeGreyLightSurface,
    badgeGreyContrastSurface: LightThemeColors.badgeGreyContrastSurface,
    badgeBlueLightSurface: LightThemeColors.badgeBlueLightSurface,
    badgeGreenSurface: LightThemeColors.badgeGreenSurface,
    badgeOrangeSurface: LightThemeColors.badgeOrangeSurface,
    badgeRedSurface: LightThemeColors.badgeRedSurface,
    badgeRedContrastSurface: LightThemeColors.badgeRedContrastSurface,
    badgeGreySurface: LightThemeColors.badgeGreySurface,
    badgeYellowSurface: LightThemeColors.badgeYellowSurface,
    badgeYellowContrastSurface: LightThemeColors.badgeYellowContrastSurface,
    badgeBlueSurface: LightThemeColors.badgeBlueSurface,
    badgeGreyIcon: LightThemeColors.badgeGreyIcon,
    badgeRedIcon: LightThemeColors.badgeRedIcon,
    badgeGreyText: LightThemeColors.badgeGreyText,
    badgeGreyDisabledText: LightThemeColors.badgeGreyDisabledText,
    badgeContrastGreenText: LightThemeColors.badgeContrastGreenText,
    badgeGreenText: LightThemeColors.badgeGreenText,
    badgeContrastOrangeText: LightThemeColors.badgeContrastOrangeText,
    badgeOrangeText: LightThemeColors.badgeOrangeText,
    badgeContrastRedText: LightThemeColors.badgeContrastRedText,
    badgeRedText: LightThemeColors.badgeRedText,
    badgeContrastBlueText: LightThemeColors.badgeContrastBlueText,
    badgeBlueText: LightThemeColors.badgeBlueText,
    badgeYellowText: LightThemeColors.badgeYellowText,
    badgeContrastYellowText: LightThemeColors.badgeContrastYellowText,
    badgeWhiteText: LightThemeColors.badgeWhiteText,
    buttonPrimaryBg: LightThemeColors.primaryAction,
    buttonPrimaryBgHover: LightThemeColors.primaryActionHover,
    buttonSecondaryBg: GlobalColors.brand50,
    buttonSecondaryBgHover: GlobalColors.neutral100,
    buttonPrimaryDestructiveBg: GlobalColors.negativeDefault,
    buttonPrimaryDestructiveBgHover: GlobalColors.negative600,
    buttonSecondaryDestructiveBg: GlobalColors.negative100,
    buttonSecondaryDestructiveBgHover: GlobalColors.negative50,
    buttonDisabledBg: GlobalColors.neutral200,
    buttonComplementaryPrimaryBgHover:
        LightThemeColors.complementaryActionHover,
    buttonComplementarySecondaryBgHover: GlobalColors.complementary100,
    navigationControlsBgPrimary: GlobalColors.neutral700,
    navigationControlsActionBg: GlobalColors.neutral200,
    buttonPrimaryText: GlobalColors.white,
    buttonSecondaryText: LightThemeColors.primaryAction,
    buttonSecondaryTextHover: LightThemeColors.primaryActionHover,
    buttonTertiaryText: LightThemeColors.primaryAction,
    buttonTertiaryTextHover: LightThemeColors.primaryActionHover,
    buttonSecondaryDestructiveText: GlobalColors.negativeDefault,
    buttonSecondaryDestructiveTextHover: GlobalColors.negative600,
    buttonTertiaryDestructiveText: GlobalColors.negativeDefault,
    buttonTertiaryDestructiveTextHover: GlobalColors.negative600,
    buttonComplementarySecondaryText: LightThemeColors.complementaryAction,
    buttonComplementarySecondaryTextHover:
        LightThemeColors.complementaryActionHover,
    buttonComplementaryTertiaryText: LightThemeColors.complementaryAction,
    buttonComplementaryTertiaryTextHover:
        LightThemeColors.complementaryActionHover,
    buttonDisabledText: LightThemeColors.textDisabled,
    buttonIconPrimary: GlobalColors.white,
    buttonIconPrimaryHover: GlobalColors.white,
    buttonIconSecondary: LightThemeColors.primaryAction,
    buttonIconSecondaryHover: LightThemeColors.primaryActionHover,
    buttonIconTertiary: LightThemeColors.primaryAction,
    buttonIconTertiaryHover: LightThemeColors.primaryActionHover,
    buttonIconDisabled: LightThemeColors.textDisabled,
    buttonIconComplementarySecondary: LightThemeColors.complementaryAction,
    buttonIconComplementarySecondaryHover:
        LightThemeColors.complementaryActionHover,
    buttonIconComplementaryTertiary: LightThemeColors.complementaryAction,
    buttonIconComplementaryTertiaryHover:
        LightThemeColors.complementaryActionHover,
    buttonIconNegativeSecondary: GlobalColors.negativeDefault,
    buttonIconNegativeSecondaryHover: GlobalColors.negative600,
    buttonIconNegativeTertiary: GlobalColors.negativeDefault,
    buttonIconNegativeTertiaryHover: GlobalColors.negative600,
    iconBrand: GlobalColors.brandDefault,
    iconComplementary: GlobalColors.complementaryDefault,
    iconNeutralPrimary: GlobalColors.neutralDefault,
    iconNeutralSecondary: GlobalColors.neutral600,
    iconNeutralTertiary: GlobalColors.neutral500,
    iconRed: GlobalColors.negativeDefault,
    iconGreen: GlobalColors.successDefault,
    iconInfo: GlobalColors.infoDefault,
    iconSuccess: GlobalColors.successDefault,
    brandAngularGradient: [],
    neutralAngularGradient: [],
    backgroundActive: GlobalColors.neutral200,
    backgroundSelected: GlobalColors.neutral700,
    textActive: GlobalColors.neutral200,
    textSelected: GlobalColors.neutral700,
    fieldSurface: GlobalColors.offWhite,
    illustrationSurface: GlobalColors.offWhite,
    illustrationGreenContrast: GlobalColors.success400,
    illustrationGreyNeutral: GlobalColors.neutral200,
    illustrationGreyLight: GlobalColors.neutral50,
    illustrationGreyContrast: GlobalColors.neutral400,
    badgeGreenContrastSurface: LightThemeColors.badgeGreenContrastSurface,
    badgeBlueContrastSurface: LightThemeColors.badgeBlueContrastSurface,
    badgeBorderGreen: GlobalColors.success200,
    badgeGreenContrast: GlobalColors.success800,
    badgeSurfaceYellowContrast: GlobalColors.alert100,
    badgetextYellowContrast: GlobalColors.alert800,
    badgeBorderYellow: GlobalColors.alert200,
    badgeTextRedContrast: GlobalColors.negative800,
    badgeBorderRed: GlobalColors.negative200,
    badgeBorderGrey: GlobalColors.neutral200,
    badgeSurfaceBlueContrast: GlobalColors.complementary100,
    badgeTextBlueContrast: GlobalColors.complementary900,
    badgeBorderBlue: GlobalColors.complementary200,
    badgeSurfaceRedContrast: GlobalColors.negative100,
    badgeTextGrey: GlobalColors.neutral500,
    badgeSurfaceBlue: GlobalColors.complementaryDefault,
    badgeTextWhite: GlobalColors.white,
    badgeIconGrey: GlobalColors.neutral500,
    badgeTurquoiseContrastSurface: GlobalColors.turquoise,
    textTurquoiseContrast: GlobalColors.lightTurquoise,
    badgeTurquoiseBorder: GlobalColors.lightTurquoise200,
    badgeSurfaceOrangeContrast: GlobalColors.brand100,
    textOrangeContrast: GlobalColors.brand800,
    badgeBorderOrange: GlobalColors.brand200,
    badgeIconTurquoise: GlobalColors.turquoise500,
    complementary950: GlobalColors.complementary950,
  );

  static const CopelColors dark = CopelColors(
    primaryAction: DarkThemeColors.primaryAction,
    primaryActionHover: DarkThemeColors.primaryActionHover,
    secondaryAction: DarkThemeColors.secondaryAction,
    secondaryActionHover: DarkThemeColors.secondaryActionHover,
    tertiaryAction: DarkThemeColors.tertiaryAction,
    tertiaryActionHover: DarkThemeColors.tertiaryActionHover,
    complementaryAction: DarkThemeColors.complementaryAction,
    complementaryActionHover: DarkThemeColors.complementaryActionHover,
    brand900: GlobalColors.brand900,
    complementary50: GlobalColors.complementary50,
    textPrimary: DarkThemeColors.textPrimary,
    textSecondary: DarkThemeColors.textSecondary,
    textTertiary: DarkThemeColors.textTertiary,
    textDisabled: DarkThemeColors.textDisabled,
    brandText: DarkThemeColors.textBrandContrast,
    complementaryText: DarkThemeColors.textComplementary,
    borderNeutral: DarkThemeColors.borderNeutral,
    borderHover: DarkThemeColors.borderHover,
    borderFilled: DarkThemeColors.borderFilled,
    borderSelected: DarkThemeColors.borderSelected,
    borderError: DarkThemeColors.borderError,
    borderSuccess: DarkThemeColors.borderSuccess,
    selectionStrokeDefault: DarkThemeColors.selectionStrokeDefault,
    selectionStrokeError: DarkThemeColors.selectionStrokeError,
    selectionFillActive: DarkThemeColors.selectionFillActive,
    selectionIconDisabled: DarkThemeColors.selectionIconDisabled,
    selectionFillDisabled: DarkThemeColors.selectionFillDisabled,
    pageSurface: DarkThemeColors.pageSurface,
    brandSurface: DarkThemeColors.brandSurface,
    complementarySurface: DarkThemeColors.complementarySurface,
    successSurface: DarkThemeColors.successSurface,
    alertSurface: DarkThemeColors.alertSurface,
    negativeSurface: DarkThemeColors.negativeSurface,
    infoSurface: DarkThemeColors.infoSurface,
    fieldDisabledSurface: DarkThemeColors.fieldDisabledSurface,
    successPrimary: DarkThemeColors.successPrimary,
    successText: DarkThemeColors.successText,
    alertPrimary: DarkThemeColors.alertPrimary,
    alertText: DarkThemeColors.alertText,
    negativePrimary: DarkThemeColors.negativePrimary,
    negativeText: DarkThemeColors.negativeText,
    infoPrimary: DarkThemeColors.infoPrimary,
    infoText: DarkThemeColors.infoText,
    transparentSurface: DarkThemeColors.transparentSurface,
    selectionFillDefault: DarkThemeColors.selectionFillDefault,
    selectionFillButtonGroup: DarkThemeColors.selectionFillButtonGroupActive,
    lightBrandSurface: DarkThemeColors.brandLightSurface,
    brandHoverSurface: DarkThemeColors.brandHoverSurface,
    successLightSurface: DarkThemeColors.lightSuccessSurface,
    successHoverSurface: GlobalColors.success700,
    lightComplementarySurface: DarkThemeColors.lightComplementarySurface,
    complementaryHoverSurface: GlobalColors.complementary700,
    lightAlertSurface: DarkThemeColors.alertSurface,
    alertHoverSurface: GlobalColors.alert700,
    lightNegativeSurface: DarkThemeColors.negativeSurface,
    lightHoverNegativeSurface: GlobalColors.negative700,
    negativeHoverSurface: GlobalColors.negative700,
    lightInfoSurface: DarkThemeColors.infoSurface,
    infoHoverSurface: GlobalColors.info700,
    fieldHover: GlobalColors.neutral800,
    greySurface: GlobalColors.neutral700,
    greyHoverSurface: GlobalColors.neutral600,
    badgeGreenLightSurface: DarkThemeColors.badgeGreenLightSurface,
    badgeOrangeLightSurface: DarkThemeColors.badgeOrangeLightSurface,
    badgeRedLightSurface: DarkThemeColors.badgeRedLightSurface,
    badgeGreyLightSurface: DarkThemeColors.badgeGreyLightSurface,
    badgeGreyContrastSurface: DarkThemeColors.badgeGreyContrastSurface,
    badgeBlueLightSurface: DarkThemeColors.badgeBlueLightSurface,
    badgeGreenSurface: DarkThemeColors.badgeGreenSurface,
    badgeOrangeSurface: DarkThemeColors.badgeOrangeSurface,
    badgeRedSurface: DarkThemeColors.badgeRedSurface,
    badgeRedContrastSurface: DarkThemeColors.badgeRedContrastSurface,
    badgeGreySurface: DarkThemeColors.badgeGreySurface,
    badgeYellowSurface: DarkThemeColors.badgeYellowSurface,
    badgeYellowContrastSurface: DarkThemeColors.badgeYellowContrastSurface,
    badgeBlueSurface: DarkThemeColors.badgeBlueSurface,
    badgeBlueContrastSurface: DarkThemeColors.badgeBlueContrastSurface,
    badgeGreyIcon: DarkThemeColors.badgeGreyIcon,
    badgeRedIcon: DarkThemeColors.badgeRedIcon,
    badgeGreyText: DarkThemeColors.badgeGreyText,
    badgeGreyDisabledText: DarkThemeColors.badgeGreyDisabledText,
    badgeContrastGreenText: DarkThemeColors.badgeContrastGreenText,
    badgeGreenText: DarkThemeColors.badgeGreenText,
    badgeContrastOrangeText: DarkThemeColors.badgeContrastOrangeText,
    badgeOrangeText: DarkThemeColors.badgeOrangeText,
    badgeContrastRedText: DarkThemeColors.badgeContrastRedText,
    badgeRedText: DarkThemeColors.badgeRedText,
    badgeContrastBlueText: DarkThemeColors.badgeContrastBlueText,
    badgeBlueText: DarkThemeColors.badgeBlueText,
    badgeYellowText: DarkThemeColors.badgeYellowText,
    badgeContrastYellowText: DarkThemeColors.badgeContrastYellowText,
    badgeWhiteText: DarkThemeColors.badgeWhiteText,
    buttonPrimaryBg: DarkThemeColors.primaryAction,
    buttonPrimaryBgHover: DarkThemeColors.primaryActionHover,
    buttonSecondaryBg: GlobalColors.brand950,
    buttonSecondaryBgHover: GlobalColors.neutral800,
    buttonPrimaryDestructiveBg: GlobalColors.negativeDefault,
    buttonPrimaryDestructiveBgHover: GlobalColors.negative600,
    buttonSecondaryDestructiveBg: GlobalColors.negative950,
    buttonSecondaryDestructiveBgHover: GlobalColors.negative950,
    buttonDisabledBg: GlobalColors.neutral800,
    buttonComplementaryPrimaryBgHover: DarkThemeColors.complementaryActionHover,
    buttonComplementarySecondaryBgHover:
        DarkThemeColors.buttonComplementaryBackgroundHover,
    navigationControlsBgPrimary: GlobalColors.neutral700,
    navigationControlsActionBg: GlobalColors.neutral200,
    buttonPrimaryText: GlobalColors.white,
    buttonSecondaryText: DarkThemeColors.primaryAction,
    buttonSecondaryTextHover: DarkThemeColors.primaryActionHover,
    buttonTertiaryText: DarkThemeColors.primaryAction,
    buttonTertiaryTextHover: DarkThemeColors.primaryActionHover,
    buttonSecondaryDestructiveText: GlobalColors.negative400,
    buttonSecondaryDestructiveTextHover: GlobalColors.negative300,
    buttonTertiaryDestructiveText: GlobalColors.negative400,
    buttonTertiaryDestructiveTextHover: GlobalColors.negative300,
    buttonComplementarySecondaryText: GlobalColors.complementary400,
    buttonComplementarySecondaryTextHover:
        DarkThemeColors.complementaryActionHover,
    buttonComplementaryTertiaryText: DarkThemeColors.complementaryAction,
    buttonComplementaryTertiaryTextHover:
        DarkThemeColors.complementaryActionHover,
    buttonDisabledText: DarkThemeColors.textDisabled,
    buttonIconPrimary: GlobalColors.white,
    buttonIconPrimaryHover: GlobalColors.white,
    buttonIconSecondary: DarkThemeColors.primaryAction,
    buttonIconSecondaryHover: DarkThemeColors.primaryActionHover,
    buttonIconTertiary: DarkThemeColors.primaryAction,
    buttonIconTertiaryHover: DarkThemeColors.primaryActionHover,
    buttonIconDisabled: DarkThemeColors.textDisabled,
    buttonIconComplementarySecondary: DarkThemeColors.complementaryAction,
    buttonIconComplementarySecondaryHover:
        DarkThemeColors.complementaryActionHover,
    buttonIconComplementaryTertiary: DarkThemeColors.complementaryAction,
    buttonIconComplementaryTertiaryHover:
        DarkThemeColors.complementaryActionHover,
    buttonIconNegativeSecondary: GlobalColors.negative400,
    buttonIconNegativeSecondaryHover: GlobalColors.negative300,
    buttonIconNegativeTertiary: GlobalColors.negative400,
    buttonIconNegativeTertiaryHover: GlobalColors.negative300,
    iconBrand: GlobalColors.brandDefault,
    iconComplementary: GlobalColors.complementaryDefault,
    iconNeutralPrimary: GlobalColors.neutral100,
    iconNeutralSecondary: GlobalColors.neutral400,
    iconNeutralTertiary: GlobalColors.neutral500,
    iconRed: GlobalColors.negative400,
    iconGreen: GlobalColors.success500,
    iconInfo: GlobalColors.info400,
    iconSuccess: GlobalColors.successDefault,
    brandAngularGradient: [],
    neutralAngularGradient: [],
    backgroundActive: GlobalColors.neutral200,
    backgroundSelected: GlobalColors.neutral700,
    textActive: GlobalColors.neutral200,
    textSelected: GlobalColors.neutral700,
    fieldSurface: GlobalColors.neutralDefault,
    illustrationSurface: GlobalColors.neutralDefault,
    illustrationGreenContrast: GlobalColors.success400,
    illustrationGreyNeutral: GlobalColors.neutral600,
    illustrationGreyLight: GlobalColors.neutral800,
    illustrationGreyContrast: GlobalColors.neutral400,
    badgeGreenContrastSurface: DarkThemeColors.badgeGreenContrastSurface,
    badgeBorderGreen: GlobalColors.success200,
    badgeGreenContrast: GlobalColors.success800,
    badgeSurfaceYellowContrast: GlobalColors.alert100,
    badgetextYellowContrast: GlobalColors.alert800,
    badgeBorderYellow: GlobalColors.alert200,
    badgeTextRedContrast: GlobalColors.negative800,
    badgeBorderRed: GlobalColors.negative200,
    badgeBorderGrey: GlobalColors.neutral200,
    badgeSurfaceBlueContrast: GlobalColors.complementary100,
    badgeTextBlueContrast: GlobalColors.complementary900,
    badgeBorderBlue: GlobalColors.complementary200,
    badgeSurfaceRedContrast: GlobalColors.negative100,
    badgeTextGrey: GlobalColors.neutral500,
    badgeSurfaceBlue: GlobalColors.complementaryDefault,
    badgeTextWhite: GlobalColors.white,
    badgeIconGrey: GlobalColors.neutral500,
    badgeTurquoiseContrastSurface: GlobalColors.turquoise,
    textTurquoiseContrast: GlobalColors.lightTurquoise,
    badgeTurquoiseBorder: GlobalColors.lightTurquoise200,
    badgeSurfaceOrangeContrast: GlobalColors.brand100,
    textOrangeContrast: GlobalColors.brand800,
    badgeBorderOrange: GlobalColors.brand200,
    badgeIconTurquoise: GlobalColors.turquoise500,
    borderLight: GlobalColors.neutral200,
    complementary950: GlobalColors.complementary950,
  );
}

class GlobalColors {
  const GlobalColors._();

  // Brand
  static const Color brand50 = Color(0xFFFFF5E3);
  static const Color brand100 = Color(0xFFFFEDCE);
  static const Color brand200 = Color(0xFFFFE0A9);
  static const Color brand300 = Color(0xFFFFC972);
  static const Color brand400 = Color(0xFFFEA739);
  static const Color brand500 = Color(0xFFFC8B13);
  static const Color brandDefault = Color(0xFF0284C7);
  static const Color brand700 = Color(0xFFC4540A);
  static const Color brand800 = Color(0xFF9C4210);
  static const Color brand900 = Color(0xFF7D3811);
  static const Color brand950 = Color(0xFF441B06);

  // BrandCOM
  static const Color brandCOM50 = Color(0xFFF1FCFB);
  static const Color brandCOM100 = Color(0xFFD1F6F2);
  static const Color brandCOM200 = Color(0xFFA3ECE5);
  static const Color brandCOM300 = Color(0xFF6DDBD5);
  static const Color brandCOM400 = Color(0xFF3FC2BF);
  static const Color brandCOMDefault = Color(0xFF239998);
  static const Color brandCOM600 = Color(0xFF1C8485);
  static const Color brandCOM700 = Color(0xFF1A696B);
  static const Color brandCOM800 = Color(0xFF195456);
  static const Color brandCOM900 = Color(0xFF194648);
  static const Color brandCOM950 = Color(0xFF09272A);

  // Neutral
  static const Color neutral50 = Color(0xFFF9FAFB);
  static const Color neutral100 = Color(0xFFF3F4F6);
  static const Color neutral200 = Color(0xFFE5E7EB);
  static const Color neutral300 = Color(0xFFD1D5DB);
  static const Color neutral400 = Color(0xFF9CA3AF);
  static const Color neutral500 = Color(0xFF6B7280);
  static const Color neutral600 = Color(0xFF4B5563);
  static const Color neutral700 = Color(0xFF374151);
  static const Color neutral800 = Color(0xFF1F2937);
  static const Color neutralDefault = Color(0xFF111827);
  static const Color neutral950 = Color(0xFF030712);

  // Negative
  static const Color negative50 = Color(0xFFFDF3F3);
  static const Color negative100 = Color(0xFFFCE4E5);
  static const Color negative200 = Color(0xFFFACED0);
  static const Color negative300 = Color(0xFFF4ADB0);
  static const Color negative400 = Color(0xFFEC7D81);
  static const Color negativeDefault = Color(0xFFE05359);
  static const Color negative600 = Color(0xFFCC3B3C);
  static const Color negative700 = Color(0xFFA52B2D);
  static const Color negative800 = Color(0xFF8E262A);
  static const Color negative900 = Color(0xFF772528);
  static const Color negative950 = Color(0xFF400F11);

  // Alert
  static const Color alert50 = Color(0xFFFFFEE7);
  static const Color alert100 = Color(0xFFFFFDC1);
  static const Color alert200 = Color(0xFFFFF686);
  static const Color alert300 = Color(0xFFFFE941);
  static const Color alert400 = Color(0xFFFFD80D);
  static const Color alertDefault = Color(0xFFFFC800);
  static const Color alert600 = Color(0xFFD19200);
  static const Color alert700 = Color(0xFFA66802);
  static const Color alert800 = Color(0xFF89510A);
  static const Color alert900 = Color(0xFF74420F);
  static const Color alert950 = Color(0xFF442204);

  // Success
  static const Color success50 = Color(0xFFF3F9EC);
  static const Color success100 = Color(0xFFE5F2D5);
  static const Color success200 = Color(0xFFCCE6B0);
  static const Color success300 = Color(0xFFAAD581);
  static const Color success400 = Color(0xFF8BC259);
  static const Color success500 = Color(0xFF689F38);
  static const Color successDefault = Color(0xFF54852B);
  static const Color success700 = Color(0xFF416625);
  static const Color success800 = Color(0xFF365222);
  static const Color success900 = Color(0xFF304621);
  static const Color success950 = Color(0xFF17260D);

  // Info
  static const Color info50 = Color(0xFFF1F3FD);
  static const Color info100 = Color(0xFFDEE3FB);
  static const Color info200 = Color(0xFFC5D0F8);
  static const Color info300 = Color(0xFF9DB2F3);
  static const Color info400 = Color(0xFF6F8BEB);
  static const Color infoDefault = Color(0xFF4A61E3);
  static const Color info600 = Color(0xFF3946D7);
  static const Color info700 = Color(0xFF2F34C6);
  static const Color info800 = Color(0xFF2C2DA1);
  static const Color info900 = Color(0xFF292B7F);
  static const Color info950 = Color(0xFF1D1D4E);

  // Complementary
  static const Color complementary50 = Color(0xFFEFF7FF);
  static const Color complementary100 = Color(0xFFDBECFE);
  static const Color complementary200 = Color(0xFFBFDEFE);
  static const Color complementary300 = Color(0xFF94CBFC);
  static const Color complementary400 = Color(0xFF61ADF9);
  static const Color complementary500 = Color(0xFF3C8CF5);
  static const Color complementaryDefault = Color(0xFF206AE9);
  static const Color complementary700 = Color(0xFF1E59D7);
  static const Color complementary800 = Color(0xFF1F49AE);
  static const Color complementary900 = Color(0xFF1F4089);
  static const Color complementary950 = Color(0xFF172854);

  // Neutral Alpha
  static const Color neutralAlpha50 = Color(0x0D030712); // 5%
  static const Color neutralAlpha100 = Color(0x1A030712); // 10%
  static const Color neutralAlpha200 = Color(0x33030712); // 20%
  static const Color neutralAlpha300 = Color(0x4D030712); // 30%
  static const Color neutralAlpha400 = Color(0x66030712); // 40%
  static const Color neutralAlpha500 = Color(0x80030712); // 50%
  static const Color neutralAlpha600 = Color(0x99030712); // 60%
  static const Color neutralAlpha700 = Color(0xB3030712); // 70%
  static const Color neutralAlpha800 = Color(0xCC030712); // 80%
  static const Color neutralAlpha900 = Color(0xE6030712); // 90%
  static const Color neutralAlpha950 = Color(0xF2030712); // 95%

  // White Alpha
  static const Color whiteAlpha50 = Color(0x0DFFFFFF); // 5%
  static const Color whiteAlpha100 = Color(0x1AFFFFFF); // 10%
  static const Color whiteAlpha200 = Color(0x33FFFFFF); // 20%
  static const Color whiteAlpha300 = Color(0x4DFFFFFF); // 30%
  static const Color whiteAlpha400 = Color(0x66FFFFFF); // 40%
  static const Color whiteAlpha500 = Color(0x80FFFFFF); // 50%
  static const Color whiteAlpha600 = Color(0x99FFFFFF); // 60%
  static const Color whiteAlpha700 = Color(0xB3FFFFFF); // 70%
  static const Color whiteAlpha800 = Color(0xCCFFFFFF); // 80%
  static const Color whiteAlpha900 = Color(0xE6FFFFFF); // 90%
  static const Color whiteAlpha950 = Color(0xF2FFFFFF); // 95%

  // Generic Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color offWhite = Color(0xFFFAFAFA);
  static const Color turquoise = Color(0xFFD1F6F2);
  static const Color lightTurquoise = Color(0xFF195456);
  static const Color lightTurquoise200 = Color(0xFFA3ECE5);
  static const Color turquoise500 = Color(0xFF239998);
}

class LightThemeColors {
  const LightThemeColors._();

  // Light Theme Text Colors
  static const Color primaryAction = GlobalColors.brandDefault;
  static const Color primaryActionHover = GlobalColors.brand500;
  static const Color secondaryAction = GlobalColors.brand400;
  static const Color secondaryActionHover = GlobalColors.brand300;
  static const Color tertiaryAction = GlobalColors.brand100;
  static const Color tertiaryActionHover = GlobalColors.brand50;
  static const Color complementaryAction = GlobalColors.complementary500;
  static const Color complementaryActionHover = GlobalColors.complementary500;
  static const Color textPrimary = GlobalColors.neutralDefault;
  static const Color textSecondary = GlobalColors.neutral600;
  static const Color textTertiary = GlobalColors.neutral500;
  static const Color textDisabled = GlobalColors.neutral400;
  static const Color textBrandContrast = GlobalColors.brand950;
  static const Color textBrand = GlobalColors.brandDefault;
  static const Color textComplementary = GlobalColors.complementary950;
  static const Color textActive = GlobalColors.neutral700;
  static const Color textSelected = GlobalColors.white;
  static const Color borderNeutral = GlobalColors.neutral300;
  static const Color borderLight = GlobalColors.neutral200;
  static const Color borderHover = GlobalColors.neutral400;
  static const Color borderFilled = GlobalColors.neutral500;
  static const Color borderSelected = GlobalColors.brandDefault;
  static const Color borderError = GlobalColors.negativeDefault;
  static const Color borderSuccess = GlobalColors.successDefault;

  //Selection
  static const Color selectionStrokeDefault = GlobalColors.neutral500;
  static const Color selectionStrokeError = GlobalColors.negativeDefault;
  static const Color selectionFillActive = GlobalColors.brandDefault;
  static const Color selectionFillDefault = GlobalColors.neutral400;
  static const Color selectionIconDisabled = GlobalColors.neutral300;
  static const Color selectionFillDisabled = GlobalColors.neutral100;

  //Button Group
  static const Color selectionFillButtonGroupSelected = GlobalColors.neutral700;
  static const Color selectionFillButtonGroupActive = GlobalColors.neutral200;
  static const Color selectionFillButtonGroupDisabled = GlobalColors.neutral100;
  static const Color selectionTextButtonGroupSelected = GlobalColors.white;
  static const Color selectionTextButtonGroupActive = GlobalColors.neutral700;
  static const Color selectionTextButtonGroupDisabled = GlobalColors.neutral400;
  static const Color selectionIconButtonGroupSelected = GlobalColors.white;
  static const Color selectionIconButtonGroupActive = GlobalColors.neutral400;
  static const Color selectionIconButtonGroupDisabled = GlobalColors.neutral700;

  //Ratings
  static const Color selectionRatingNotSelected = GlobalColors.neutral200;
  static const Color selectionRatingVeryGood = GlobalColors.successDefault;
  static const Color selectionRatingVeryGoodHover = GlobalColors.success400;
  static const Color selectionRatingGood = GlobalColors.success400;
  static const Color selectionRatingGoodHover = GlobalColors.success300;
  static const Color selectionRatingNeutral = GlobalColors.brand500;
  static const Color selectionRatingNeutralHover = GlobalColors.brand400;
  static const Color selectionRatingBad = GlobalColors.negative400;
  static const Color selectionRatingBadHover = GlobalColors.negative300;
  static const Color selectionRatingVeryBad = GlobalColors.negative600;
  static const Color selectionRatingVeryBadHover = GlobalColors.negativeDefault;

  //Surface
  static const Color pageSurface = GlobalColors.white;
  static const Color brandLightSurface = GlobalColors.brand100;
  static const Color brandSurface = GlobalColors.brand400;
  static const Color brandHoverSurface = GlobalColors.brand300;
  static const Color successLightSurface = GlobalColors.success100;
  static const Color successSurface = GlobalColors.successDefault;
  static const Color successHoverSurface = GlobalColors.success500;
  static const Color complementaryLightSurface = GlobalColors.complementary100;
  static const Color complementarySurface = GlobalColors.complementaryDefault;
  static const Color complementaryHoverSurface = GlobalColors.complementary500;
  static const Color alertLightSurface = GlobalColors.alert100;
  static const Color alertSurface = GlobalColors.alertDefault;
  static const Color alertHoverSurface = GlobalColors.alert400;
  static const Color negativeLightSurface = GlobalColors.negative100;
  static const Color negativeLightHoverSurface = GlobalColors.negative50;
  static const Color negativeSurface = GlobalColors.negativeDefault;
  static const Color negativeHoverSurface = GlobalColors.negative400;
  static const Color infoLightSurface = GlobalColors.info100;
  static const Color infoSurface = GlobalColors.infoDefault;
  static const Color infoHoverSurface = GlobalColors.info400;
  static const Color greySurface = GlobalColors.neutral400;
  static const Color greyHoverSurface = GlobalColors.neutral300;
  static const Color fieldDisabledSurface = GlobalColors.neutral100;
  static const Color fieldHoverSurface = GlobalColors.neutral100;
  static const Color modalSurface = GlobalColors.neutralAlpha500;
  static const Color fadeSurface = GlobalColors.whiteAlpha500;
  static const Color badgeSurfaceTurquoiseContrast =
      GlobalColors.neutralAlpha500;

  //System Messages
  static const Color successPrimary = GlobalColors.successDefault;
  static const Color successText = GlobalColors.success900;
  static const Color alertPrimary = GlobalColors.alert600;
  static const Color alertText = GlobalColors.alert900;
  static const Color negativePrimary = GlobalColors.negativeDefault;
  static const Color negativeText = GlobalColors.negative900;
  static const Color infoPrimary = GlobalColors.infoDefault;
  static const Color infoText = GlobalColors.info900;
  static const Color transparentSurface = GlobalColors.transparent;

  //Badges
  static const Color badgeGreenLightSurface = GlobalColors.successDefault;
  static const Color badgeGreenContrastSurface = GlobalColors.success100;
  static const Color badgeBlueContrastSurface = GlobalColors.complementary100;
  static const Color badgeOrangeLightSurface = GlobalColors.successDefault;
  static const Color badgeRedLightSurface = GlobalColors.successDefault;
  static const Color badgeGreyLightSurface = GlobalColors.neutral100;
  static const Color badgeGreyContrastSurface = GlobalColors.neutral100;
  static const Color badgeBlueLightSurface = GlobalColors.successDefault;
  static const Color badgeGreenSurface = GlobalColors.successDefault;
  static const Color badgeOrangeSurface = GlobalColors.brand400;
  static const Color badgeRedSurface = GlobalColors.negativeDefault;
  static const Color badgeRedContrastSurface = GlobalColors.negative100;
  static const Color badgeGreySurface = GlobalColors.neutral500;
  static const Color badgeYellowSurface = GlobalColors.alertDefault;
  static const Color badgeYellowContrastSurface = GlobalColors.alert100;
  static const Color badgeBlueSurface = GlobalColors.complementaryDefault;
  static const Color badgeGreyIcon = GlobalColors.neutral500;
  static const Color badgeRedIcon = GlobalColors.negativeDefault;
  static const Color badgeGreyText = GlobalColors.neutral500;
  static const Color badgeGreyDisabledText = GlobalColors.neutral400;
  static const Color badgeContrastGreenText = GlobalColors.success900;
  static const Color badgeGreenText = GlobalColors.successDefault;
  static const Color badgeContrastOrangeText = GlobalColors.brand950;
  static const Color badgeOrangeText = GlobalColors.brand400;
  static const Color badgeContrastRedText = GlobalColors.negative950;
  static const Color badgeRedText = GlobalColors.negativeDefault;
  static const Color badgeContrastBlueText = GlobalColors.complementary950;
  static const Color badgeBlueText = GlobalColors.complementaryDefault;
  static const Color badgeYellowText = GlobalColors.alert600;
  static const Color badgeContrastYellowText = GlobalColors.alert800;
  static const Color badgeWhiteText = GlobalColors.white;
  static const Color badgeAlert = GlobalColors.alertDefault;
}

class DarkThemeColors {
  const DarkThemeColors._();

  // Dark Theme Text Colors
  static const Color primaryAction = GlobalColors.brandDefault;
  static const Color primaryActionHover = GlobalColors.brand500;
  static const Color secondaryAction = GlobalColors.brand800;
  static const Color secondaryActionHover = GlobalColors.brand700;
  static const Color tertiaryAction = GlobalColors.brand950;
  static const Color tertiaryActionHover = GlobalColors.brand50;
  static const Color complementaryAction = GlobalColors.complementary400;
  static const Color complementaryActionHover = GlobalColors.complementary900;
  static const Color textPrimary = GlobalColors.neutral100;
  static const Color textSecondary = GlobalColors.neutral400;
  static const Color textTertiary = GlobalColors.neutral500;
  static const Color textDisabled = GlobalColors.neutral600;
  static const Color textBrandContrast = GlobalColors.brand50;
  static const Color textBrand = GlobalColors.brandDefault;
  static const Color textComplementary = GlobalColors.complementary50;
  static const Color borderNeutral = GlobalColors.neutral700;
  static const Color borderLight = GlobalColors.neutral200;
  static const Color borderHover = GlobalColors.neutral600;
  static const Color borderFilled = GlobalColors.neutral500;
  static const Color borderSelected = GlobalColors.brand500;
  static const Color borderError = GlobalColors.negative400;
  static const Color borderSuccess = GlobalColors.success500;

  //Selection
  static const Color selectionStrokeDefault = GlobalColors.neutral500;
  static const Color selectionStrokeError = GlobalColors.negative400;
  static const Color selectionFillActive = GlobalColors.brand500;
  static const Color selectionIconDisabled = GlobalColors.neutral600;
  static const Color selectionFillDisabled = GlobalColors.neutral800;
  static const Color selectionFillDefault = GlobalColors.neutral400;

  //button Group
  static const Color selectionFillButtonGroupDisabled =
      GlobalColors.neutralDefault;
  static const Color selectionFillButtonGroupActive = GlobalColors.neutral700;
  static const Color selectionFillButtonGroupSelected = GlobalColors.neutral500;
  static const Color selectionTextButtonGroupSelected = GlobalColors.white;
  static const Color selectionTextButtonGroupActive = GlobalColors.white;
  static const Color selectionTextButtonGroupDisabled = GlobalColors.neutral600;
  static const Color selectionIconButtonGroupSelected = GlobalColors.white;
  static const Color selectionIconButtonGroupActive = GlobalColors.white;
  static const Color selectionIconButtonGroupDisabled = GlobalColors.neutral600;
  static const Color buttonComplementaryBackground =
      GlobalColors.complementary950;
  static const Color buttonComplementaryBackgroundHover =
      GlobalColors.complementary950;

  //Ratings
  static const Color selectionRatingNotSelected = GlobalColors.neutral700;
  static const Color selectionRatingVeryGood = GlobalColors.success500;
  static const Color selectionRatingVeryGoodHover = GlobalColors.success400;
  static const Color selectionRatingGood = GlobalColors.success400;
  static const Color selectionRatingGoodHover = GlobalColors.success300;
  static const Color selectionRatingNeutral = GlobalColors.brand500;
  static const Color selectionRatingNeutralHover = GlobalColors.brand400;
  static const Color selectionRatingBad = GlobalColors.negative400;
  static const Color selectionRatingBadHover = GlobalColors.negative300;
  static const Color selectionRatingVeryBad = GlobalColors.negativeDefault;
  static const Color selectionRatingVeryBadHover = GlobalColors.negative400;

  //Surface
  static const Color pageSurface = GlobalColors.neutralDefault;
  static const Color brandLightSurface = GlobalColors.brand950;
  static const Color brandSurface = GlobalColors.brand400;
  static const Color brandHoverSurface = GlobalColors.brand300;
  static const Color lightSuccessSurface = GlobalColors.success950;
  static const Color successSurface = GlobalColors.successDefault;
  static const Color successHoverSurface = GlobalColors.success500;
  static const Color lightComplementarySurface = GlobalColors.complementary950;
  static const Color complementarySurface = GlobalColors.complementaryDefault;
  static const Color complementaryHoverSurface = GlobalColors.complementary500;
  static const Color alertLightSurface = GlobalColors.alert950;
  static const Color alertSurface = GlobalColors.alertDefault;
  static const Color alertHoverSurface = GlobalColors.alert400;
  static const Color negativeLightSurface = GlobalColors.negative950;
  static const Color negativeLightHoverSurface = GlobalColors.negative900;
  static const Color negativeSurface = GlobalColors.negativeDefault;
  static const Color negativeHoverSurface = GlobalColors.negative400;
  static const Color infoLightSurface = GlobalColors.info950;
  static const Color infoSurface = GlobalColors.infoDefault;
  static const Color infoHoverSurface = GlobalColors.info400;
  static const Color greySurface = GlobalColors.neutral500;
  static const Color greyHoverSurface = GlobalColors.neutral400;
  static const Color fieldDisabledSurface = GlobalColors.neutralDefault;
  static const Color fieldHoverSurface = GlobalColors.neutralDefault;
  static const Color modalSurface = GlobalColors.neutralAlpha500;
  static const Color fadeSurface = GlobalColors.whiteAlpha500;

  //System Messages
  static const Color successPrimary = GlobalColors.success500;
  static const Color successText = GlobalColors.success100;
  static const Color alertPrimary = GlobalColors.alertDefault;
  static const Color alertText = GlobalColors.alert100;
  static const Color negativePrimary = GlobalColors.negative400;
  static const Color negativeText = GlobalColors.negative100;
  static const Color infoPrimary = GlobalColors.info400;
  static const Color infoText = GlobalColors.info100;

  //Badges
  static const Color badgeGreenLightSurface = GlobalColors.success950;
  static const Color badgeGreenContrastSurface = GlobalColors.success100;
  static const Color badgeBlueContrastSurface = GlobalColors.complementary950;
  static const Color badgeOrangeLightSurface = GlobalColors.brand950;
  static const Color badgeRedLightSurface = GlobalColors.negative950;
  static const Color badgeGreyLightSurface = GlobalColors.neutralDefault;
  static const Color badgeGreyContrastSurface = GlobalColors.neutralDefault;
  static const Color badgeBlueLightSurface = GlobalColors.complementary950;
  static const Color badgeGreenSurface = GlobalColors.successDefault;
  static const Color badgeOrangeSurface = GlobalColors.brand400;
  static const Color badgeRedSurface = GlobalColors.negativeDefault;
  static const Color badgeRedContrastSurface = GlobalColors.negative950;
  static const Color badgeGreySurface = GlobalColors.neutral500;
  static const Color badgeYellowSurface = GlobalColors.alertDefault;
  static const Color badgeYellowContrastSurface = GlobalColors.alert900;
  static const Color badgeBlueSurface = GlobalColors.complementaryDefault;
  static const Color badgeGreyIcon = GlobalColors.neutral400;
  static const Color badgeRedIcon = GlobalColors.negativeDefault;
  static const Color badgeGreyText = GlobalColors.neutral400;
  static const Color badgeGreyDisabledText = GlobalColors.neutral600;
  static const Color badgeContrastGreenText = GlobalColors.success100;
  static const Color badgeGreenText = GlobalColors.successDefault;
  static const Color badgeContrastOrangeText = GlobalColors.brand100;
  static const Color badgeOrangeText = GlobalColors.brand400;
  static const Color badgeContrastRedText = GlobalColors.negative100;
  static const Color badgeRedText = GlobalColors.negativeDefault;
  static const Color badgeContrastBlueText = GlobalColors.complementary100;
  static const Color badgeBlueText = GlobalColors.complementaryDefault;
  static const Color badgeYellowText = GlobalColors.alertDefault;
  static const Color badgeContrastYellowText = GlobalColors.alert100;
  static const Color badgeWhiteText = GlobalColors.white;

  static const Color transparentSurface = GlobalColors.transparent;
}
