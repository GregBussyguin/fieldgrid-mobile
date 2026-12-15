import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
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
    final colors = context.fieldColors;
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
        horizontal: FieldSpacings.spacingMd,
        vertical: FieldSpacings.spacingSm,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho do Ativo
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(FieldSpacings.spacingXs),
                decoration: BoxDecoration(
                  color: colors.lightBrandSurface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.my_location_rounded,
                  color: colors.primaryAction,
                  size: FieldSizes.sizeLg,
                ),
              ),
              const SizedBox(width: FieldSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldText.bodyBoldMd(
                      text: HomeStrings.capacitorAssetTitle(name),
                      context: context,
                      color: colors.textPrimary,
                    ),
                    FieldText.bodyRegularSm(
                      text: HomeStrings.nodeAssetIdLabel(nodeAssetId),
                      context: context,
                      color: colors.textTertiary,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: FieldSpacings.spacingXs,
                  vertical: FieldSpacings.spacing2xs,
                ),
                decoration: BoxDecoration(
                  color: colors.lightBrandSurface,
                  borderRadius: BorderRadius.circular(
                    FieldBorderRadius.borderRadius2xs,
                  ),
                ),
                child: FieldText.bodyRegularSm(
                  text: tipoBanco.toUpperCase(),
                  context: context,
                  color: colors.primaryAction,
                ),
              ),
            ],
          ),

          const SizedBox(height: FieldSpacings.spacingMd),
          const Divider(),
          const SizedBox(height: FieldSpacings.spacingXs),

          // Card de Informações Detalhadas do Ativo
          Container(
            padding: const EdgeInsets.all(FieldSpacings.spacingSm),
            decoration: BoxDecoration(
              color: colors.lightBrandSurface,
              borderRadius: BorderRadius.circular(
                FieldBorderRadius.borderRadius2xs,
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
                      size: FieldSizes.sizeSm,
                      color: colors.primaryAction,
                    ),
                    const SizedBox(width: FieldSpacings.spacing2xs),
                    FieldText.bodySemiBoldSm(
                      text: HomeStrings.assetIdentificationLabel(name),
                      context: context,
                      color: colors.textPrimary,
                    ),
                  ],
                ),
                const SizedBox(height: FieldSpacings.spacing2xs),
                Row(
                  children: [
                    Icon(
                      Icons.hub,
                      size: FieldSizes.sizeXs,
                      color: colors.textTertiary,
                    ),
                    const SizedBox(width: FieldSpacings.spacing2xs),
                    FieldText.bodyRegularSm(
                      text: HomeStrings.nodeIdentifierLabel(nodeAssetId),
                      context: context,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
                const SizedBox(height: FieldSpacings.spacing2xs),
                Row(
                  children: [
                    Icon(
                      Icons.map,
                      size: FieldSizes.sizeXs,
                      color: colors.textTertiary,
                    ),
                    const SizedBox(width: FieldSpacings.spacing2xs),
                    FieldText.bodyRegularSm(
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
            const SizedBox(height: FieldSpacings.spacingSm),
            SizedBox(
              width: double.infinity,
              child: FieldButtons.primary(
                label: HomeStrings.startNavigation,
                onPressed: () {
                  Navigator.of(context).pop();
                  onNavigate?.call();
                },
              ),
            ),
          ],
          const SizedBox(height: FieldSpacings.spacingMd),
        ],
      ),
    );
  }
}
