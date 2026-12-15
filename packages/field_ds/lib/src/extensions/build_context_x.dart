import 'package:flutter/material.dart';
import '../theme/field_colors.dart';

extension FieldThemeContextX on BuildContext {
  FieldColors get fieldColors =>
      Theme.of(this).extension<FieldColors>() ?? FieldColors.light;

  /// Backward compatibility alias during migration
  FieldColors get copelColors => fieldColors;
}
