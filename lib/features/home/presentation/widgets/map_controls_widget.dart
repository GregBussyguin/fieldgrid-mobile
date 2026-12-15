import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'map_layers_bottom_sheet.dart';

/// Componente de Controles do Mapa herdado para uso tanto fora quanto dentro do modo de navegação.
class MapControlsWidget extends StatelessWidget {
  final MapLibreMapController? mapController;
  final VoidCallback? onToggleRoutePlanner;
  final bool isRoutePlannerActive;
  final VoidCallback? onToggle3DNavigation;
  final bool is3DMode;
  final VoidCallback? onToggleMockNavigation;
  final bool isMockNavigationActive;
  final VoidCallback? onToggleTracking;
  final bool isTracking;

  const MapControlsWidget({
    super.key,
    required this.mapController,
    this.onToggleRoutePlanner,
    this.isRoutePlannerActive = false,
    this.onToggle3DNavigation,
    this.is3DMode = false,
    this.onToggleMockNavigation,
    this.isMockNavigationActive = false,
    this.onToggleTracking,
    this.isTracking = true,
  });

  void _showLayersModal(BuildContext context) {
    GeofieldModalBottomSheet.show(
      context: context,
      title: HomeStrings.mapLayersTitle,
      showCloseButton: false,
      child: const MapLayersBottomSheet(),
    );
  }

  void _adjustZoom(bool zoomIn) {
    if (mapController == null) return;
    if (zoomIn) {
      mapController!.animateCamera(CameraUpdate.zoomIn());
    } else {
      mapController!.animateCamera(CameraUpdate.zoomOut());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Camadas do mapa
        CopelButtons.iconPrimary(
          icon: Icon(Icons.layers, color: colors.primaryAction),
          onPressed: () => _showLayersModal(context),
        ),

        // Modo 3D / Bússola
        if (onToggle3DNavigation != null) ...[
          const SizedBox(height: CopelSpacings.spacingXs),
          CopelButtons.iconPrimary(
            icon: Icon(
              is3DMode ? Icons.threed_rotation : Icons.explore_outlined,
              color: is3DMode ? colors.primaryAction : colors.textSecondary,
            ),
            onPressed: onToggle3DNavigation,
          ),
        ],

        // Alternar Simulação (Mock) / GPS Real
        if (onToggleMockNavigation != null) ...[
          const SizedBox(height: CopelSpacings.spacingXs),
          CopelButtons.iconPrimary(
            icon: Icon(
              isMockNavigationActive
                  ? Icons.alt_route_rounded
                  : Icons.gps_fixed_rounded,
              color: isMockNavigationActive
                  ? colors.primaryAction
                  : colors.textSecondary,
            ),
            onPressed: onToggleMockNavigation,
          ),
        ],

        // Centralizar / Rastrear Câmera
        if (onToggleTracking != null) ...[
          const SizedBox(height: CopelSpacings.spacingXs),
          CopelButtons.iconPrimary(
            icon: Icon(
              isTracking ? Icons.navigation_rounded : Icons.my_location,
              color: isTracking ? colors.primaryAction : colors.textSecondary,
            ),
            onPressed: onToggleTracking,
          ),
        ],

        const SizedBox(height: CopelSpacings.spacingSm),

        // Zoom In (+)
        CopelButtons.iconPrimary(
          icon: Icon(Icons.add, color: colors.primaryAction),
          onPressed: () => _adjustZoom(true),
        ),

        const SizedBox(height: CopelSpacings.spacingXs),

        // Zoom Out (-)
        CopelButtons.iconPrimary(
          icon: Icon(Icons.remove, color: colors.primaryAction),
          onPressed: () => _adjustZoom(false),
        ),
      ],
    );
  }
}
