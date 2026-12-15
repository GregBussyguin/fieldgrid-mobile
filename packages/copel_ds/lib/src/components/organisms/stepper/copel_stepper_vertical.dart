import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelStepperVertical extends StatelessWidget {
  const CopelStepperVertical({required this.items, super.key});

  final List<CopelStepperItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(items.length, (index) {
        final item = items[index];
        final isLast = index == items.length - 1;

        return _StepItem(
          index: index + 1,
          title: item.title,
          description: item.description,
          tag: item.tag,
          state: item.state,
          showLine: !isLast,
        );
      }),
    );
  }
}

class _StepItem extends StatelessWidget {
  const _StepItem({
    required this.index,
    required this.title,
    required this.state,
    required this.showLine,
    this.description,
    this.tag,
  });

  final int index;
  final String title;
  final String? description;
  final String? tag;
  final CopelStepperState state;
  final bool showLine;

  @override
  Widget build(BuildContext context) {
    final colors = _resolveColors(state, context);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              _buildLeading(colors, context),
              if (showLine)
                const Expanded(
                  child: CopelDivider(
                    axis: Axis.vertical,
                  ),
                ),
            ],
          ),
          const SizedBox(width: CopelSpacings.spacingMd),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: CopelSpacings.spacingMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CopelText.bodySemiBoldMd(
                    text: title,
                    context: context,
                    color: state == CopelStepperState.inactive
                        ? context.copelColors.textDisabled
                        : context.copelColors.textSecondary,
                  ),
                  if (description != null) ...[
                    const SizedBox(height: CopelSpacings.spacing2xs),
                    CopelText.bodyRegularMd(
                      text: description!,
                      context: context,
                      color: state == CopelStepperState.inactive
                          ? context.copelColors.textDisabled
                          : context.copelColors.textSecondary,
                    ),
                  ],
                  if (tag != null) ...[
                    const SizedBox(height: CopelSpacings.spacing2xs),
                    CopelBadge.custom(
                      label: tag!,
                      textColor: context.copelColors.badgeGreyText,
                      backgroundColor: context.copelColors.fieldDisabledSurface,
                      isTextOnly: true,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeading(_StepColors colors, BuildContext context) {
    if (state == CopelStepperState.completed) {
      return SizedBox(
        width: CopelSizes.sizeXl,
        height: CopelSizes.sizeXl,
        child: Center(
          child: CopelIconsSvg.checkOkCirculo(
            color: colors.text,
          ),
        ),
      );
    }

    return SizedBox(
      width: CopelSizes.sizeXl,
      height: CopelSizes.sizeXl,
      child: Center(
        child: Container(
          width: CopelSizes.sizeLg,
          height: CopelSizes.sizeLg,
          decoration: BoxDecoration(
            color: colors.background,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: CopelText.bodyRegularMd(
            text: index.toString(),
            context: context,
            color: colors.text,
          ),
        ),
      ),
    );
  }
}

class CopelStepperItem {
  const CopelStepperItem({
    required this.title,
    required this.state,
    this.description,
    this.tag,
  });
  final String title;
  final String? description;
  final String? tag;
  final CopelStepperState state;
}

enum CopelStepperState { completed, active, inactive }

class _StepColors {
  const _StepColors({required this.background, required this.text});
  final Color background;
  final Color text;
}

_StepColors _resolveColors(CopelStepperState state, BuildContext context) {
  switch (state) {
    case CopelStepperState.completed:
      return _StepColors(
        background: Colors.transparent,
        text: context.copelColors.iconGreen,
      );

    case CopelStepperState.active:
      return _StepColors(
        background: context.copelColors.complementarySurface,
        text: Colors.white,
      );

    case CopelStepperState.inactive:
      return _StepColors(
        background: context.copelColors.fieldDisabledSurface,
        text: context.copelColors.textDisabled,
      );
  }
}
