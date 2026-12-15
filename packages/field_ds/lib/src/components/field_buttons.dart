import 'package:flutter/material.dart';
import '../extensions/build_context_x.dart';

abstract class FieldButtons {
  static Widget primary({
    required String title,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    IconData? leadingIcon,
    IconData? trailingIcon,
    double? width,
    double? height,
  }) {
    return Builder(
      builder: (context) {
        final colors = context.fieldColors;
        final btn = ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.primaryAction,
            foregroundColor: Colors.white,
            elevation: 0,
            minimumSize: Size(width ?? (isFullWidth ? double.infinity : 64), height ?? 44),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : Row(
                  mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (leadingIcon != null) ...[
                      Icon(leadingIcon, size: 18),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      title,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    if (trailingIcon != null) ...[
                      const SizedBox(width: 8),
                      Icon(trailingIcon, size: 18),
                    ],
                  ],
                ),
        );
        return isFullWidth ? SizedBox(width: double.infinity, child: btn) : btn;
      },
    );
  }

  static Widget secondary({
    required String title,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    IconData? leadingIcon,
    IconData? trailingIcon,
    double? width,
    double? height,
  }) {
    return Builder(
      builder: (context) {
        final colors = context.fieldColors;
        final btn = OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.primaryAction,
            side: BorderSide(color: colors.primaryAction),
            elevation: 0,
            minimumSize: Size(width ?? (isFullWidth ? double.infinity : 64), height ?? 44),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: colors.primaryAction),
                )
              : Row(
                  mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (leadingIcon != null) ...[
                      Icon(leadingIcon, size: 18),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      title,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    if (trailingIcon != null) ...[
                      const SizedBox(width: 8),
                      Icon(trailingIcon, size: 18),
                    ],
                  ],
                ),
        );
        return isFullWidth ? SizedBox(width: double.infinity, child: btn) : btn;
      },
    );
  }

  static Widget tertiary({
    required String title,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    IconData? leadingIcon,
    IconData? trailingIcon,
  }) {
    return Builder(
      builder: (context) {
        final colors = context.fieldColors;
        return TextButton(
          style: TextButton.styleFrom(
            foregroundColor: colors.textSecondary,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          onPressed: isLoading ? null : onPressed,
          child: Row(
            mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: 18),
                const SizedBox(width: 8),
              ],
              Text(
                title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, size: 18),
              ],
            ],
          ),
        );
      },
    );
  }

  static Widget iconPrimary({
    required Widget icon,
    required VoidCallback onPressed,
    double size = 44.0,
    Color? backgroundColor,
  }) {
    return Material(
      color: backgroundColor ?? Colors.white,
      shape: const CircleBorder(),
      elevation: 2,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: size,
          height: size,
          child: Center(child: icon),
        ),
      ),
    );
  }
}

/// Backward compatibility alias
typedef CopelButtons = FieldButtons;
