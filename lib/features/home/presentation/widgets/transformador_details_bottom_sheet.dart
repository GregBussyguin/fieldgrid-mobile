import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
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
    final colors = context.copelColors;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: CopelSpacings.spacingMd,
        vertical: CopelSpacings.spacingSm,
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
                size: CopelSizes.sizeLg,
              ),
              const SizedBox(width: CopelSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldMd(
                      text: transformador.nome.isNotEmpty ? transformador.nome : 'Transformador ${transformador.cod}',
                      context: context,
                      color: colors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: 'Tipo: ${transformador.transformador.isNotEmpty ? transformador.transformador : HomeStrings.notAvailable} | Cód: ${transformador.cod.isNotEmpty ? transformador.cod : HomeStrings.notAvailable}',
                      context: context,
                      color: colors.textTertiary,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: CopelSpacings.spacingMd),
          const Divider(),
          const SizedBox(height: CopelSpacings.spacingXs),

          Container(
            padding: const EdgeInsets.all(CopelSpacings.spacingSm),
            decoration: BoxDecoration(
              color: context.copelColors.lightBrandSurface,
              borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadius2xs),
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
                  const SizedBox(height: CopelSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailCode,
                    value: transformador.cod,
                    icon: Icons.qr_code,
                  ),
                ],
                if (transformador.transformador.isNotEmpty) ...[
                  const SizedBox(height: CopelSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailOperatorType,
                    value: transformador.transformador,
                    icon: Icons.electrical_services,
                  ),
                ],
                if (transformador.tensaoParam.isNotEmpty) ...[
                  const SizedBox(height: CopelSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailVoltage,
                    value: transformador.tensaoParam,
                    icon: Icons.electric_meter,
                  ),
                ],
                if (transformador.especificacao.isNotEmpty) ...[
                  const SizedBox(height: CopelSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailSpecification,
                    value: transformador.especificacao,
                    icon: Icons.info_outline,
                  ),
                ],
                const SizedBox(height: CopelSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailCoordinates,
                  value: '${transformador.latitude.toStringAsFixed(6)}, ${transformador.longitude.toStringAsFixed(6)}',
                  icon: Icons.map,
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
    final colors = context.copelColors;
    return Row(
      children: [
        Icon(icon, size: CopelSizes.sizeXs, color: colors.textTertiary),
        const SizedBox(width: CopelSpacings.spacing2xs),
        CopelText.bodySemiBoldSm(
          text: '$label: ',
          context: context,
          color: colors.textSecondary,
        ),
        Expanded(
          child: CopelText.bodyRegularSm(
            text: value,
            context: context,
            color: colors.textPrimary,
          ),
        ),
      ],
    );
  }
}
