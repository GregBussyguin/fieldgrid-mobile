import 'package:flutter/material.dart';

class FieldSpinner extends StatelessWidget {
  const FieldSpinner({
    super.key,
    this.size = 24.0,
    this.color,
    this.title,
    this.subtitle,
  });

  final double size;
  final Color? color;
  final String? title;
  final String? subtitle;

  factory FieldSpinner.small({Color? color}) => FieldSpinner(size: 16.0, color: color);
  factory FieldSpinner.medium({Color? color}) => FieldSpinner(size: 28.0, color: color);
  factory FieldSpinner.large({Color? color, String? title, String? subtitle}) =>
      FieldSpinner(size: 40.0, color: color, title: title, subtitle: subtitle);
  factory FieldSpinner.extraLarge({Color? color, String? title, String? subtitle}) =>
      FieldSpinner(size: 56.0, color: color, title: title, subtitle: subtitle);

  @override
  Widget build(BuildContext context) {
    final spinner = SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: size > 30 ? 3.5 : 2.5,
        color: color ?? Theme.of(context).primaryColor,
      ),
    );

    if (title == null && subtitle == null) return spinner;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        spinner,
        if (title != null) ...[
          const SizedBox(height: 12),
          Text(title!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        ],
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        ],
      ],
    );
  }
}

/// Backward compatibility alias
typedef CopelSpinner = FieldSpinner;
