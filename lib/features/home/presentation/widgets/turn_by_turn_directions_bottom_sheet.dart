import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/route_details_entity.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/route_formatting_utils.dart';

class TurnByTurnDirectionsBottomSheet extends StatelessWidget {
  final List<RouteStepEntity> steps;
  final int currentStepIndex;

  const TurnByTurnDirectionsBottomSheet({
    super.key,
    required this.steps,
    required this.currentStepIndex,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      decoration: BoxDecoration(
        color: colors.pageSurface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(CopelBorderRadius.borderRadiusMd),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: CopelSpacings.spacingSm),
            // Drag handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colors.textSecondary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: CopelSpacings.spacingSm),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: CopelSpacings.spacingMd,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.alt_route_rounded,
                    color: colors.primaryAction,
                  ),
                  const SizedBox(width: CopelSpacings.spacingSm),
                  Expanded(
                    child: CopelText.bodyBoldLg(
                      text: 'Instruções do Percurso',
                      context: context,
                      color: colors.textPrimary,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: colors.textSecondary,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(),

            // List of steps
            if (steps.isEmpty)
              Padding(
                padding: const EdgeInsets.all(CopelSpacings.spacingLg),
                child: CopelText.bodyMediumMd(
                  text: 'Nenhuma instrução detalhada disponível para esta rota.',
                  context: context,
                  color: colors.textSecondary,
                ),
              )
            else
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: CopelSpacings.spacingMd,
                    vertical: CopelSpacings.spacingSm,
                  ),
                  itemCount: steps.length,
                  separatorBuilder: (context, index) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final step = steps[index];
                    final isCurrent = index == currentStepIndex;
                    final icon = RouteFormattingUtils.getManeuverIcon(
                      maneuverType: step.maneuverType,
                      modifier: step.maneuverModifier,
                    );
                    final distanceText =
                        RouteFormattingUtils.formatDistance(step.distanceMeters);
                    final street = step.streetName.isNotEmpty
                        ? step.streetName
                        : 'Siga pela via';

                    return Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: CopelSpacings.spacingSm,
                        horizontal: CopelSpacings.spacingXs,
                      ),
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? colors.primaryAction.withValues(alpha: 0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          CopelBorderRadius.borderRadiusSm,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(CopelSpacings.spacingXs),
                            decoration: BoxDecoration(
                              color: isCurrent
                                  ? colors.primaryAction
                                  : colors.textSecondary.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              icon,
                              color: isCurrent ? Colors.white : colors.textPrimary,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: CopelSpacings.spacingSm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CopelText.bodyBoldLg(
                                      text: distanceText,
                                      context: context,
                                      color: isCurrent
                                          ? colors.primaryAction
                                          : colors.textPrimary,
                                    ),
                                    if (isCurrent) ...[
                                      const SizedBox(width: CopelSpacings.spacingXs),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: CopelSpacings.spacing2xs,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.primaryAction,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: CopelText.bodyRegularSm(
                                          text: 'Atual',
                                          context: context,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 2),
                                CopelText.bodyMediumMd(
                                  text: street,
                                  context: context,
                                  color: colors.textSecondary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: CopelSpacings.spacingSm),
          ],
        ),
      ),
    );
  }
}

extension TurnByTurnDirectionsBottomSheetExtension on BuildContext {
  void showTurnByTurnDirections({
    required List<RouteStepEntity> steps,
    required int currentStepIndex,
  }) {
    showModalBottomSheet<void>(
      context: this,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TurnByTurnDirectionsBottomSheet(
        steps: steps,
        currentStepIndex: currentStepIndex,
      ),
    );
  }
}
