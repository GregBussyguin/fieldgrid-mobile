import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CopelText {
  static Color defaultTextColor(BuildContext context) {
    return context.copelColors.textPrimary;
  }

  static Text defaultText({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    double? fontSize,
    bool isBold = false,
    bool isSemibold = false,
    bool isMedium = false,
    bool isItalic = false,
    bool isUnderline = false,
    bool isStrikeThrough = false,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) {
    return Text(
      text,
      key: key,
      style: GoogleFonts.inter(
        color: color ?? defaultTextColor(context),
        fontSize: fontSize ?? CopelFontSize.fontSizeMd,
        fontWeight: isBold
            ? FontWeight.bold
            : isSemibold
            ? FontWeight.w600
            : isMedium
            ? FontWeight.w500
            : FontWeight.normal,
        fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        decoration: isUnderline
            ? TextDecoration.underline
            : isStrikeThrough
            ? TextDecoration.lineThrough
            : TextDecoration.none,
      ),

      textAlign: textAlign,
      overflow: overflowText ? TextOverflow.ellipsis : null,
      maxLines: maxLines,
    );
  }

  static Text display5Xl({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize5xl,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text display4Xl({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize4xl,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text display3Xl({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize3xl,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text headline2Xl({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize2xl,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text headlineXl({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeXl,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text headlineLg({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool? overflowText,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeLg,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText ?? false,
    maxLines: maxLines,
  );

  static Text buttonLg({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
    bool isBold = true,
    bool isMedium = false,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeLg,
    isBold: isBold,
    isMedium: isMedium,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text subtitleMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
    isSemibold: true,
  );

  static Text bodyBoldMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodyBoldLg({
    required String text,
    required BuildContext context,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeLg,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodyBoldXl({
    required String text,
    required BuildContext context,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeXl,
    isBold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodySemiBoldMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isSemibold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodySemiBoldSm({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isSemibold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodyMediumMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isMedium: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodyMediumSm({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isMedium: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodyRegularMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodyRegularSm({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text bodyRegularUnderSm({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
    isUnderline: true,
  );

  static Text bodyRegularUnderMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
    isUnderline: true,
  );

  static Text bodySemiBoldUnderMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isSemibold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
    isUnderline: true,
  );

  static Text bodySemiBoldUnderSm({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isSemibold: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
    isUnderline: true,
  );

  static Text tagMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isMedium: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text tagSm({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isMedium: true,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text captionMd({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  static Text badgeSm({
    required String text,
    required BuildContext context,
    Key? key,
    Color? color,
    TextAlign? textAlign,
    bool overflowText = false,
    int? maxLines,
  }) => defaultText(
    key: key,
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    textAlign: textAlign,
    overflowText: overflowText,
    maxLines: maxLines,
  );

  // ------------------------------------------------
  // Design System TextSpan
  // ------------------------------------------------
  static TextSpan defaultTextSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    bool isBold = false,
    bool isSemibold = false,
    bool isMedium = false,
    bool isItalic = false,
    bool isUnderline = false,
    bool isStrikeThrough = false,
    GestureRecognizer? recognizer,
  }) {
    return TextSpan(
      text: text,
      recognizer: recognizer,
      style: GoogleFonts.inter(
        color: color ?? defaultTextColor(context),
        fontSize: fontSize ?? CopelFontSize.fontSizeMd,
        fontWeight: isBold
            ? FontWeight.bold
            : isSemibold
            ? FontWeight.w600
            : isMedium
            ? FontWeight.w500
            : FontWeight.normal,
        fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        decoration: isUnderline
            ? TextDecoration.underline
            : isStrikeThrough
            ? TextDecoration.lineThrough
            : TextDecoration.none,
      ),
    );
  }

  static TextSpan display5XlSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize5xl,
    isBold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan display4XlSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize4xl,
    isBold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan display3XlSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize3xl,
    isBold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan headline2XlSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSize2xl,
    isBold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan headlineXlSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeXl,
    isBold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan headlineLgSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeLg,
    isBold: true,
    color: color,
    recognizer: recognizer,
  );
  static TextSpan buttonLgSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
    bool isBold = true,
    bool isMedium = false,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeLg,
    isBold: isBold,
    isMedium: isMedium,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan subtitleMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isBold: true,
    isSemibold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan bodyBoldMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isBold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan bodySemiBoldMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isSemibold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan bodySemiBoldSmSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isSemibold: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan bodyMediumMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isMedium: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan bodyRegularMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan bodyRegularUnderMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    color: color,
    isUnderline: true,
    recognizer: recognizer,
  );

  static TextSpan bodySemiBoldUnderMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isSemibold: true,
    color: color,
    isUnderline: true,
    recognizer: recognizer,
  );

  static TextSpan bodySemiBoldUnderSmSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isSemibold: true,
    color: color,
    isUnderline: true,
    recognizer: recognizer,
  );

  static TextSpan bodyRegularSmSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan bodyRegularUnderSmSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    isUnderline: true,
    recognizer: recognizer,
  );

  static TextSpan tagMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeMd,
    isMedium: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan tagSmSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    isMedium: true,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan captionMdSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    recognizer: recognizer,
  );

  static TextSpan badgeSmSpan({
    required String text,
    required BuildContext context,
    Color? color,
    double? fontSize,
    GestureRecognizer? recognizer,
  }) => defaultTextSpan(
    text: text,
    context: context,
    fontSize: CopelFontSize.fontSizeSm,
    color: color,
    recognizer: recognizer,
  );
}
