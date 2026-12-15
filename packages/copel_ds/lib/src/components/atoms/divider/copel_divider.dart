import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum CopelDividerSize { thin, medium }

class CopelDivider extends StatelessWidget {
  const CopelDivider({
    super.key,
    this.axis = Axis.horizontal,
    this.size = CopelDividerSize.thin,
  });
  final Axis axis;
  final CopelDividerSize size;

  double _resolveThickness() {
    switch (size) {
      case CopelDividerSize.thin:
        return 1;
      case CopelDividerSize.medium:
        return 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.copelColors.borderNeutral;
    final thickness = _resolveThickness();

    if (axis == Axis.vertical) {
      return VerticalDivider(
        thickness: thickness,
        width: thickness,
        color: color,
      );
    }

    return Divider(thickness: thickness, height: thickness, color: color);
  }
}
