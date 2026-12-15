import 'package:flutter/material.dart';

class FieldTextField extends StatelessWidget {
  const FieldTextField({
    super.key,
    this.label,
    this.controller,
    this.placeholder,
    this.textInputAction,
    this.onSubmitted,
    this.leftIcon,
    this.onLeftIconTap,
    this.rightIcon,
    this.onRightIconTap,
    this.obscureText = false,
    this.keyboardType,
    this.enabled = true,
    this.errorText,
    this.onChanged,
  });

  final String? label;
  final TextEditingController? controller;
  final String? placeholder;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Widget? leftIcon;
  final VoidCallback? onLeftIconTap;
  final Widget? rightIcon;
  final VoidCallback? onRightIconTap;
  final bool obscureText;
  final TextInputType? keyboardType;
  final bool enabled;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  factory FieldTextField.regular({
    String? label,
    TextEditingController? controller,
    String? placeholder,
    TextInputAction? textInputAction,
    ValueChanged<String>? onSubmitted,
    Widget? leftIcon,
    VoidCallback? onLeftIconTap,
    Widget? rightIcon,
    VoidCallback? onRightIconTap,
    bool obscureText = false,
    TextInputType? keyboardType,
    bool enabled = true,
    String? errorText,
    ValueChanged<String>? onChanged,
  }) =>
      FieldTextField(
        label: label,
        controller: controller,
        placeholder: placeholder,
        textInputAction: textInputAction,
        onSubmitted: onSubmitted,
        leftIcon: leftIcon,
        onLeftIconTap: onLeftIconTap,
        rightIcon: rightIcon,
        onRightIconTap: onRightIconTap,
        obscureText: obscureText,
        keyboardType: keyboardType,
        enabled: enabled,
        errorText: errorText,
        onChanged: onChanged,
      );

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      onChanged: onChanged,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: (label != null && label!.isNotEmpty) ? label : null,
        hintText: placeholder,
        errorText: errorText,
        prefixIcon: leftIcon != null
            ? (onLeftIconTap != null
                ? IconButton(icon: leftIcon!, onPressed: onLeftIconTap)
                : Padding(padding: const EdgeInsets.all(12), child: leftIcon))
            : null,
        suffixIcon: rightIcon != null
            ? (onRightIconTap != null
                ? IconButton(icon: rightIcon!, onPressed: onRightIconTap)
                : Padding(padding: const EdgeInsets.all(12), child: rightIcon))
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF0284C7), width: 1.5),
        ),
      ),
    );
  }
}

/// Backward compatibility alias
typedef CopelTextField = FieldTextField;
