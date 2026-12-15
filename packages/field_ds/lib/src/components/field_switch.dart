import 'package:flutter/material.dart';
import '../extensions/build_context_x.dart';

class FieldSwitch extends StatelessWidget {
  const FieldSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.fieldColors;
    return Switch(
      value: value,
      onChanged: onChanged,
      activeColor: colors.primaryAction,
      activeTrackColor: colors.lightBrandSurface,
    );
  }
}

/// Backward compatibility alias
typedef CopelSwitch = FieldSwitch;
