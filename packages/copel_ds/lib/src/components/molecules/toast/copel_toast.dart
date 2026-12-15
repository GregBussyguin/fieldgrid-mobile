import 'dart:async';
import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelToast extends StatefulWidget {
  const CopelToast._({
    required this.icon,
    required this.text,
    required this.message,
    required this.backgroundColor,
    required this.iconColor,
    required this.textColor,
    required this.progressColor,
    this.progressBackgroundColor,
    this.actionLabel,
    this.onAction,
    this.duration = const Duration(seconds: 3),
    super.key,
  });

  factory CopelToast.success({
    required Widget icon,
    required String text,
    required String message,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    Key? key,
  }) => CopelToast._(
    icon: icon,
    text: text,
    message: message,
    backgroundColor: GlobalColors.success50,
    iconColor: GlobalColors.success500,
    textColor: GlobalColors.neutral800,
    actionLabel: actionLabel,
    onAction: onAction,
    key: key,
    duration: duration,
    progressColor: GlobalColors.successDefault,
  );

  factory CopelToast.neutralDark({
    required Widget icon,
    required String text,
    required String message,
    required Color iconColor,
    required Color progressColor,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    Key? key,
  }) => CopelToast._(
    icon: icon,
    text: text,
    message: message,
    backgroundColor: GlobalColors.neutral800,
    iconColor: iconColor,
    textColor: GlobalColors.neutral50,
    actionLabel: actionLabel,
    onAction: onAction,
    key: key,
    duration: duration,
    progressColor: progressColor,
    progressBackgroundColor: GlobalColors.neutral300,
  );

  factory CopelToast.warning({
    required Widget icon,
    required String text,
    required String message,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    Key? key,
  }) => CopelToast._(
    icon: icon,
    text: text,
    message: message,
    backgroundColor: GlobalColors.alert50,
    iconColor: GlobalColors.alert600,
    textColor: GlobalColors.neutral800,
    actionLabel: actionLabel,
    onAction: onAction,
    key: key,
    duration: duration,
    progressColor: GlobalColors.alert400,
  );

  factory CopelToast.error({
    required Widget icon,
    required String text,
    required String message,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    Key? key,
  }) => CopelToast._(
    icon: icon,
    text: text,
    message: message,
    backgroundColor: GlobalColors.negative50,
    iconColor: GlobalColors.negativeDefault,
    textColor: GlobalColors.neutral800,
    actionLabel: actionLabel,
    onAction: onAction,
    key: key,
    duration: duration,
    progressColor: GlobalColors.negative400,
  );

  factory CopelToast.info({
    required Widget icon,
    required String text,
    required String message,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    Key? key,
  }) => CopelToast._(
    icon: icon,
    text: text,
    message: message,
    backgroundColor: GlobalColors.info50,
    iconColor: GlobalColors.infoDefault,
    textColor: GlobalColors.neutral800,
    actionLabel: actionLabel,
    onAction: onAction,
    key: key,
    duration: duration,
    progressColor: GlobalColors.info400,
  );

  factory CopelToast.neutralLight({
    required Widget icon,
    required String text,
    required String message,
    required Color iconColor,
    required Color progressColor,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
    Key? key,
  }) => CopelToast._(
    icon: icon,
    text: text,
    message: message,
    backgroundColor: GlobalColors.white,
    iconColor: iconColor,
    textColor: GlobalColors.neutral800,
    actionLabel: actionLabel,
    onAction: onAction,
    key: key,
    duration: duration,
    progressColor: progressColor,
    progressBackgroundColor: const Color(0xFFD1D5DB),
  );

  final Widget icon;
  final String text;
  final String message;
  final Color backgroundColor;
  final Color iconColor;
  final Color textColor;
  final Color progressColor;
  final Color? progressBackgroundColor;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;

  @override
  State<CopelToast> createState() => _CopelToastState();
}

class _CopelToastState extends State<CopelToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    unawaited(_controller.forward());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusXs),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF030712).withValues(alpha: 0.2),
            offset: const Offset(2, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusXs),
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.only(
                top: CopelSpacings.spacingMd,
                bottom: CopelSpacings.spacingMd,
                left: CopelSpacings.spacingMd,
                right: CopelSpacings.spacing2xl,
              ),
              decoration: BoxDecoration(
                color: widget.backgroundColor,
                borderRadius: BorderRadius.circular(
                  CopelBorderRadius.borderRadiusXs,
                ),
              ),
              child: Row(
                children: [
                  widget.icon,
                  const SizedBox(width: CopelSpacings.spacingXs),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CopelText.bodyMediumSm(
                          text: widget.text,
                          context: context,
                          color: widget.iconColor,
                        ),
                        if (widget.message.isNotEmpty)
                          CopelText.bodyRegularSm(
                            text: widget.message,
                            context: context,
                            color: widget.textColor,
                          ),
                      ],
                    ),
                  ),
                  if (widget.actionLabel != null && widget.onAction != null)
                    TextButton(
                      onPressed: widget.onAction,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        widget.actionLabel!,
                        style: TextStyle(color: widget.iconColor),
                      ),
                    ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  return Stack(
                    children: [
                      Container(
                        height: 3,
                        decoration: BoxDecoration(
                          color:
                              widget.progressBackgroundColor ??
                              widget.backgroundColor,
                          borderRadius: BorderRadius.circular(360),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FractionallySizedBox(
                          widthFactor: 1 - _controller.value,
                          child: Container(
                            height: 3,
                            decoration: BoxDecoration(
                              color: widget.progressColor,
                              borderRadius: BorderRadius.circular(360),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
