import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/route_formatting_utils.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/maps_viewmodel.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/map_controls_widget.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/turn_by_turn_directions_bottom_sheet.dart';

/// Overlay de navegação 3D/2D utilizando componentes do Geofield DS, Field DS
/// e herdando os controles unificados do mapa (MapControlsWidget).
class NavigationOverlayWidget extends ConsumerWidget {
  const NavigationOverlayWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mapsState = ref.watch(mapsViewModelProvider);
    final mapsNotifier = ref.read(mapsViewModelProvider.notifier);

    final routeDetails = mapsState.currentRouteDetails;
    final currentStep = (routeDetails != null &&
            routeDetails.steps.isNotEmpty &&
            mapsState.currentStepIndex < routeDetails.steps.length)
        ? routeDetails.steps[mapsState.currentStepIndex]
        : null;

    final stepDistanceText = currentStep != null
        ? RouteFormattingUtils.formatDistance(currentStep.distanceMeters)
        : '';

    final instructionText = stepDistanceText.isNotEmpty
        ? 'Em $stepDistanceText'
        : (currentStep != null
            ? '${currentStep.maneuverType} ${currentStep.maneuverModifier}'.trim()
            : (mapsState.destinationTitle ?? 'Siga o trajeto no mapa'));

    final streetText = currentStep != null && currentStep.streetName.isNotEmpty
        ? currentStep.streetName
        : 'Siga pela rota traçada';

    final maneuverIcon = currentStep != null
        ? RouteFormattingUtils.getManeuverIcon(
            maneuverType: currentStep.maneuverType,
            modifier: currentStep.maneuverModifier,
          )
        : Icons.navigation_rounded;
    final isTracking = mapsState.isCameraTrackingCar;

    void openTurnByTurnDirections() {
      if (routeDetails != null && routeDetails.steps.isNotEmpty) {
        context.showTurnByTurnDirections(
          steps: routeDetails.steps,
          currentStepIndex: mapsState.currentStepIndex,
        );
      }
    }

    return SafeArea(
      child: Stack(
        children: [
          // 1. Card de Manobra Superior
          Positioned(
            top: FieldSpacings.spacingSm,
            left: 0,
            right: 0,
            child: GeofieldNavigationManeuverCard(
              instruction: instructionText.isNotEmpty ? instructionText : 'Siga em frente',
              street: streetText,
              icon: maneuverIcon,
              onTap: openTurnByTurnDirections,
              onClose: () => mapsNotifier.clearRoute(),
            ),
          ),

          // 2. Controles Herdados do Mapa (Herda MapControlsWidget)
          Positioned(
            right: FieldSpacings.spacingSm,
            bottom: 220,
            child: MapControlsWidget(
              mapController: mapsNotifier.mapController,
              onToggleTracking: () => mapsNotifier.toggleCameraTracking(),
              isTracking: isTracking,
            ),
          ),

          // 3. Painel Inferior (Métricas ou Conclusão/Chegada)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: mapsState.hasArrived
                ? GeofieldDestinationArrivalCard(
                    currentDestinationName: mapsState.destinationTitle ?? 'Destino',
                    nextDestinationName: mapsNotifier.pendingWaypoints.length > 1
                        ? 'Próxima Parada'
                        : null,
                    onStartNextRoute: () {
                      mapsNotifier.startNextWaypointRoute();
                    },
                    onFinishNavigation: () {
                      mapsNotifier.clearRoute();
                    },
                  )
                : GeofieldNavigationBottomPanel(
                    eta: routeDetails != null
                        ? RouteFormattingUtils.formatEtaClockTime(
                            routeDetails.totalDurationSeconds,
                          )
                        : '--',
                    timeRemaining: routeDetails != null
                        ? RouteFormattingUtils.formatDuration(
                            routeDetails.totalDurationSeconds,
                          )
                        : '--',
                    distanceRemaining: routeDetails != null
                        ? RouteFormattingUtils.formatDistance(
                            routeDetails.totalDistanceMeters,
                          )
                        : '--',
                    trafficScore: 3,
                    onExit: () {
                      mapsNotifier.clearRoute();
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
