import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
import 'package:fieldgrid_mobile/features/home/data/models/transformador_model.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';

class TransformadorDetailsBottomSheet extends StatelessWidget {
  final TransformadorModel transformador;
  final VoidCallback? onNavigate;

  const TransformadorDetailsBottomSheet({
    super.key,
    required this.transformador,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.fieldColors;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FieldSpacings.spacingMd,
        vertical: FieldSpacings.spacingSm,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.flash_on,
                color: colors.primaryAction,
                size: FieldSizes.sizeLg,
              ),
              const SizedBox(width: FieldSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldText.bodyBoldMd(
                      text: transformador.nome.isNotEmpty ? transformador.nome : 'Transformador ${transformador.cod}',
                      context: context,
                      color: colors.textPrimary,
                    ),
                    FieldText.bodyRegularSm(
                      text: 'Tipo: ${transformador.transformador.isNotEmpty ? transformador.transformador : HomeStrings.notAvailable} | Cód: ${transformador.cod.isNotEmpty ? transformador.cod : HomeStrings.notAvailable}',
                      context: context,
                      color: colors.textTertiary,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: FieldSpacings.spacingMd),
          const Divider(),
          const SizedBox(height: FieldSpacings.spacingXs),

          Container(
            padding: const EdgeInsets.all(FieldSpacings.spacingSm),
            decoration: BoxDecoration(
              color: context.fieldColors.lightBrandSurface,
              borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadius2xs),
              border: Border.all(color: colors.borderLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DetailRow(
                  label: HomeStrings.detailId,
                  value: transformador.id,
                  icon: Icons.fingerprint,
                ),
                if (transformador.cod.isNotEmpty) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailCode,
                    value: transformador.cod,
                    icon: Icons.qr_code,
                  ),
                ],
                if (transformador.transformador.isNotEmpty) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailOperatorType,
                    value: transformador.transformador,
                    icon: Icons.electrical_services,
                  ),
                ],
                if (transformador.tensaoParam.isNotEmpty) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailVoltage,
                    value: transformador.tensaoParam,
                    icon: Icons.electric_meter,
                  ),
                ],
                if (transformador.especificacao.isNotEmpty) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailSpecification,
                    value: transformador.especificacao,
                    icon: Icons.info_outline,
                  ),
                ],
                const SizedBox(height: FieldSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailCoordinates,
                  value: '${transformador.latitude.toStringAsFixed(6)}, ${transformador.longitude.toStringAsFixed(6)}',
                  icon: Icons.map,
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

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.fieldColors;
    return Row(
      children: [
        Icon(icon, size: FieldSizes.sizeXs, color: colors.textTertiary),
        const SizedBox(width: FieldSpacings.spacing2xs),
        FieldText.bodySemiBoldSm(
          text: '$label: ',
          context: context,
          color: colors.textSecondary,
        ),
        Expanded(
          child: FieldText.bodyRegularSm(
            text: value,
            context: context,
            color: colors.textPrimary,
          ),
        ),
      ],
    );
  }
}
