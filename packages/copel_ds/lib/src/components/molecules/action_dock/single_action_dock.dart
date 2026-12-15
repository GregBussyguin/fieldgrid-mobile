import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum _CopelSingleActionDockVariant { circle, circleText, button, custom }

class CopelSingleActionDock extends StatelessWidget {
  const CopelSingleActionDock._({
    required this._variant,
    super.key,
    this.smallText,
    this.bigText,
    this.buttonLabel,
    this.icon,
    this.onPressed,
    this.action,
  });

  factory CopelSingleActionDock.circle({
    required Widget icon,
    Key? key,
    String? smallText,
    String? bigText,
    VoidCallback? onPressed,
  }) => CopelSingleActionDock._(
    key: key,
    variant: _CopelSingleActionDockVariant.circle,
    smallText: smallText,
    bigText: bigText,
    icon: icon,
    onPressed: onPressed,
  );

  factory CopelSingleActionDock.circleText({
    required String smallText,
    required Widget icon,
    Key? key,
    VoidCallback? onPressed,
  }) => CopelSingleActionDock._(
    key: key,
    variant: _CopelSingleActionDockVariant.circleText,
    smallText: smallText,
    icon: icon,
    onPressed: onPressed,
  );

  factory CopelSingleActionDock.button({
    required String buttonLabel,
    Key? key,
    String? smallText,
    String? bigText,
    VoidCallback? onPressed,
  }) => CopelSingleActionDock._(
    key: key,
    variant: _CopelSingleActionDockVariant.button,
    smallText: smallText,
    bigText: bigText,
    buttonLabel: buttonLabel,
    onPressed: onPressed,
  );

  factory CopelSingleActionDock.custom({
    required Widget action,
    Key? key,
    String? smallText,
    String? bigText,
  }) => CopelSingleActionDock._(
    key: key,
    variant: _CopelSingleActionDockVariant.custom,
    smallText: smallText,
    bigText: bigText,
    action: action,
  );

  final String? smallText;
  final String? bigText;
  final String? buttonLabel;
  final Widget? icon;
  final VoidCallback? onPressed;
  final Widget? action;
  final _CopelSingleActionDockVariant _variant;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Container(
      padding: const EdgeInsets.all(CopelSpacings.spacingMd),
      decoration: BoxDecoration(
        color: colors.pageSurface,
        border: Border(
          top: BorderSide(
            color: colors.borderLight,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        bottom: false,
        child: Row(
          children: [
            if (smallText != null || bigText != null)
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (smallText != null) ...[
                      CopelText.bodyMediumMd(
                        text: smallText!,
                        context: context,
                        color: colors.textSecondary,
                      ),
                    ],
                    if (bigText != null) _buildBigText(context, colors),
                  ],
                ),
              ),
            const SizedBox(width: CopelSpacings.spacingMd),
            _buildAction(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBigText(BuildContext context, CopelColors colors) {
    if (_variant == _CopelSingleActionDockVariant.button) {
      return CopelText.headlineLg(
        text: bigText!,
        context: context,
        color: colors.textSecondary,
      );
    }
    return CopelText.headlineXl(
      text: bigText!,
      context: context,
      color: colors.textPrimary,
    );
  }

  Widget _buildAction(BuildContext context) {
    switch (_variant) {
      case _CopelSingleActionDockVariant.circle:
      case _CopelSingleActionDockVariant.circleText:
        return CopelButtons.iconPrimary(
          icon: icon!,
          onPressed: onPressed,
          isSmall: false,
        );
      case _CopelSingleActionDockVariant.button:
        return CopelButtons.primary(
          label: buttonLabel!,
          onPressed: onPressed,
        );
      case _CopelSingleActionDockVariant.custom:
        return action!;
    }
  }
}
