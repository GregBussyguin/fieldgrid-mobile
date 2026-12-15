import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelLinearProgressIndicator extends StatelessWidget {
  const CopelLinearProgressIndicator({required this.value, super.key});
  final double? value;

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      backgroundColor: context.copelColors.selectionIconDisabled,
      value: value,
      valueColor: AlwaysStoppedAnimation<Color>(
        context.copelColors.primaryAction,
      ),
      borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusSm),
    );
  }
}
