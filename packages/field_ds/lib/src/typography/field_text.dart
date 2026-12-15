import 'package:flutter/material.dart';

class FieldText extends StatelessWidget {
  const FieldText(
    this.text, {
    super.key,
    required this.style,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final TextStyle style;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: style.copyWith(color: color),
    );
  }

  factory FieldText.headlineLg(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.5),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.titleBoldLg(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.titleBoldMd(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.titleBoldSm(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.bodyBoldLg(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.bodyBoldMd(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.bodyMediumMd(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.bodyRegularMd(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.bodySemiBoldSm(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.bodyMediumSm(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.bodyRegularSm(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );

  factory FieldText.defaultText(
    String text, {
    Color? color,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) =>
      FieldText(
        text,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        color: color,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      );
}

/// Backward compatibility alias
typedef CopelText = FieldText;
