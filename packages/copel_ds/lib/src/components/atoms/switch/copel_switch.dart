// Factories declaradas após o construtor principal por legibilidade —
// o padrão de factory methods do Switch exige essa ordem.
// ignore_for_file: sort_constructors_first
import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

enum SwitchSize { small, medium, large }

class CopelSwitch extends StatelessWidget {
  const CopelSwitch({
    required this.value,
    required this.onChanged,
    required this.size,
    super.key,
    this.label,
    this.subLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final String? subLabel;
  final SwitchSize size;

  factory CopelSwitch.small({
    required bool value,
    required ValueChanged<bool> onChanged,
    Key? key,
    String? label,
    String? subLabel,
  }) => CopelSwitch(
    key: key,
    value: value,
    onChanged: onChanged,
    size: SwitchSize.small,
    label: label,
    subLabel: subLabel,
  );

  factory CopelSwitch.medium({
    required bool value,
    required ValueChanged<bool> onChanged,
    Key? key,
    String? label,
    String? subLabel,
  }) => CopelSwitch(
    key: key,
    value: value,
    onChanged: onChanged,
    size: SwitchSize.medium,
    label: label,
    subLabel: subLabel,
  );

  factory CopelSwitch.large({
    required bool value,
    required ValueChanged<bool> onChanged,
    Key? key,
    String? label,
    String? subLabel,
  }) => CopelSwitch(
    key: key,
    value: value,
    onChanged: onChanged,
    size: SwitchSize.large,
    label: label,
    subLabel: subLabel,
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          SizedBox(
            height: _getSwitchHeight(),
            child: Transform.scale(
              scale: _getSwitchScale(),
              child: CupertinoSwitch(
                value: value,
                onChanged: onChanged,
                activeTrackColor: context.copelColors.primaryAction,
                inactiveTrackColor: context.copelColors.selectionFillDefault,
                thumbColor: Colors.white,
              ),
            ),
          ),
          if (label != null || subLabel != null)
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (label != null)
                    CopelText.bodyMediumMd(text: label!, context: context),
                  if (subLabel != null)
                    CopelText.bodyRegularSm(text: subLabel!, context: context),
                ],
              ),
            ),
        ],
      ),
    );
  }

  double _getSwitchScale() {
    switch (size) {
      case SwitchSize.small:
        return 0.7;
      case SwitchSize.medium:
        return 0.8;
      case SwitchSize.large:
        return 0.9;
    }
  }

  double _getSwitchHeight() {
    switch (size) {
      case SwitchSize.small:
        return 40;
      case SwitchSize.medium:
        return 44;
      case SwitchSize.large:
        return 56;
    }
  }
}
