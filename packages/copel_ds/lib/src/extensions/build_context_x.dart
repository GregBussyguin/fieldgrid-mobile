import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

extension CopelThemeX on BuildContext {
  CopelColors get copelColors => Theme.of(this).extension<CopelColors>()!;
}
