import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';

class CapacitorDetailsBottomSheet extends StatelessWidget {
  final Map<String, dynamic> capacitor;
  final VoidCallback? onNavigate;

  const CapacitorDetailsBottomSheet({
    super.key,
    required this.capacitor,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;
    final properties = capacitor['properties'] as Map<String, dynamic>? ?? {};
    final geometry = capacitor['geometry'] as Map<String, dynamic>? ?? {};
    final coordinates = (geometry['coordinates'] as List?) ?? [0.0, 0.0];

    final double lng = coordinates.length >= 2
        ? (coordinates[0] as num).toDouble()
        : 0.0;
    final double lat = coordinates.length >= 2
        ? (coordinates[1] as num).toDouble()
        : 0.0;

    final String name = properties['name']?.toString() ?? HomeStrings.notInformed;
    final String nodeAssetId =
        capacitor['id']?.toString() ?? properties['id']?.toString() ?? HomeStrings.notAvailable;
    final String tipoBanco = properties['banco']?.toString() ?? 'Capacitor';

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: CopelSpacings.spacingMd,
        vertical: CopelSpacings.spacingSm,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho do Ativo
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(CopelSpacings.spacingXs),
                decoration: BoxDecoration(
                  color: colors.lightBrandSurface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.my_location_rounded,
                  color: colors.primaryAction,
                  size: CopelSizes.sizeLg,
                ),
              ),
              const SizedBox(width: CopelSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldMd(
                      text: HomeStrings.capacitorAssetTitle(name),
                      context: context,
                      color: colors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: HomeStrings.nodeAssetIdLabel(nodeAssetId),
                      context: context,
                      color: colors.textTertiary,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: CopelSpacings.spacingXs,
                  vertical: CopelSpacings.spacing2xs,
                ),
                decoration: BoxDecoration(
                  color: colors.lightBrandSurface,
                  borderRadius: BorderRadius.circular(
                    CopelBorderRadius.borderRadius2xs,
                  ),
                ),
                child: CopelText.bodyRegularSm(
                  text: tipoBanco.toUpperCase(),
                  context: context,
                  color: colors.primaryAction,
                ),
              ),
            ],
          ),

          const SizedBox(height: CopelSpacings.spacingMd),
          const Divider(),
          const SizedBox(height: CopelSpacings.spacingXs),

          // Card de Informações Detalhadas do Ativo
          Container(
            padding: const EdgeInsets.all(CopelSpacings.spacingSm),
            decoration: BoxDecoration(
              color: colors.lightBrandSurface,
              borderRadius: BorderRadius.circular(
                CopelBorderRadius.borderRadius2xs,
              ),
              border: Border.all(color: colors.borderLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.settings_input_component,
                      size: CopelSizes.sizeSm,
                      color: colors.primaryAction,
                    ),
                    const SizedBox(width: CopelSpacings.spacing2xs),
                    CopelText.bodySemiBoldSm(
                      text: HomeStrings.assetIdentificationLabel(name),
                      context: context,
                      color: colors.textPrimary,
                    ),
                  ],
                ),
                const SizedBox(height: CopelSpacings.spacing2xs),
                Row(
                  children: [
                    Icon(
                      Icons.hub,
                      size: CopelSizes.sizeXs,
                      color: colors.textTertiary,
                    ),
                    const SizedBox(width: CopelSpacings.spacing2xs),
                    CopelText.bodyRegularSm(
                      text: HomeStrings.nodeIdentifierLabel(nodeAssetId),
                      context: context,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
                const SizedBox(height: CopelSpacings.spacing2xs),
                Row(
                  children: [
                    Icon(
                      Icons.map,
                      size: CopelSizes.sizeXs,
                      color: colors.textTertiary,
                    ),
                    const SizedBox(width: CopelSpacings.spacing2xs),
                    CopelText.bodyRegularSm(
                      text: HomeStrings.coordinatesLabel(
                        lat.toStringAsFixed(5),
                        lng.toStringAsFixed(5),
                      ),
                      context: context,
                      color: colors.textTertiary,
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (onNavigate != null) ...[
            const SizedBox(height: CopelSpacings.spacingSm),
            SizedBox(
              width: double.infinity,
              child: CopelButtons.primary(
                label: HomeStrings.startNavigation,
                onPressed: () {
                  Navigator.of(context).pop();
                  onNavigate?.call();
                },
              ),
            ),
          ],
          const SizedBox(height: CopelSpacings.spacingMd),
        ],
      ),
    );
  }
}
