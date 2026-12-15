import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/route_details_entity.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/route_formatting_utils.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/turn_by_turn_directions_bottom_sheet.dart';

class ActiveNavigationOverlay extends StatelessWidget {
  final RouteDetailsEntity routeDetails;
  final String destinationTitle;
  final int currentStepIndex;
  final VoidCallback onStopNavigation;

  const ActiveNavigationOverlay({
    super.key,
    required this.routeDetails,
    required this.destinationTitle,
    this.currentStepIndex = 0,
    required this.onStopNavigation,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;
    final steps = routeDetails.steps;

    final currentStep = (steps.isNotEmpty && currentStepIndex < steps.length)
        ? steps[currentStepIndex]
        : null;

    final maneuverIcon = currentStep != null
        ? RouteFormattingUtils.getManeuverIcon(
            maneuverType: currentStep.maneuverType,
            modifier: currentStep.maneuverModifier,
          )
        : Icons.navigation_rounded;

    final stepDistanceText = currentStep != null
        ? RouteFormattingUtils.formatDistance(currentStep.distanceMeters)
        : '';

    final streetName = (currentStep?.streetName.isNotEmpty ?? false)
        ? currentStep!.streetName
        : 'Siga pela rota traçada';

    final totalTimeText = RouteFormattingUtils.formatDuration(
      routeDetails.totalDurationSeconds,
    );
    final totalDistText = RouteFormattingUtils.formatDistance(
      routeDetails.totalDistanceMeters,
    );

    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Top Navigation Guidance Banner
          GestureDetector(
            onTap: () {
              context.showTurnByTurnDirections(
                steps: routeDetails.steps,
                currentStepIndex: currentStepIndex,
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(
                horizontal: CopelSpacings.spacingMd,
                vertical: CopelSpacings.spacingSm,
              ),
              padding: const EdgeInsets.all(CopelSpacings.spacingMd),
              decoration: BoxDecoration(
                color: colors.primaryAction,
                borderRadius: BorderRadius.circular(
                  CopelBorderRadius.borderRadiusMd,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(CopelSpacings.spacingSm),
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      maneuverIcon,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: CopelSpacings.spacingMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (stepDistanceText.isNotEmpty)
                          CopelText.bodyBoldLg(
                            text: 'Em $stepDistanceText',
                            context: context,
                            color: Colors.white,
                          ),
                        CopelText.bodyMediumMd(
                          text: streetName,
                          context: context,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.format_list_bulleted_rounded,
                      color: Colors.white,
                    ),
                    tooltip: 'Ver todas as direções',
                    onPressed: () {
                      context.showTurnByTurnDirections(
                        steps: routeDetails.steps,
                        currentStepIndex: currentStepIndex,
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    tooltip: 'Sair da navegação',
                    onPressed: onStopNavigation,
                  ),
                ],
              ),
            ),
          ),

          // Bottom Navigation Progress Card
          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: CopelSpacings.spacingMd,
              vertical: CopelSpacings.spacingSm,
            ),
            padding: const EdgeInsets.all(CopelSpacings.spacingMd),
            decoration: BoxDecoration(
              color: colors.pageSurface,
              borderRadius: BorderRadius.circular(
                CopelBorderRadius.borderRadiusMd,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CopelText.bodyBoldLg(
                        text: '$totalTimeText • $totalDistText',
                        context: context,
                        color: colors.textPrimary,
                      ),
                      const SizedBox(height: CopelSpacings.spacing2xs),
                      CopelText.bodyRegularSm(
                        text: destinationTitle.isNotEmpty
                            ? 'Destino: $destinationTitle'
                            : 'Navegando até o destino',
                        context: context,
                        color: colors.textSecondary,
                      ),
                    ],
                  ),
                ),
                CopelButtons.secondary(
                  label: 'Sair',
                  onPressed: onStopNavigation,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
