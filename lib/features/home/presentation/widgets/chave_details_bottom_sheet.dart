import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
import 'package:fieldgrid_mobile/features/home/data/models/chave_model.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';

class ChaveDetailsBottomSheet extends StatelessWidget {
  final ChaveModel chave;
  final VoidCallback? onNavigate;

  const ChaveDetailsBottomSheet({
    super.key,
    required this.chave,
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
                Icons.alt_route,
                color: colors.primaryAction,
                size: FieldSizes.sizeLg,
              ),
              const SizedBox(width: FieldSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldText.bodyBoldMd(
                      text: chave.nome.isNotEmpty ? chave.nome : 'Chave ${chave.cod}',
                      context: context,
                      color: colors.textPrimary,
                    ),
                    FieldText.bodyRegularSm(
                      text: 'Tipo: ${chave.chave.isNotEmpty ? chave.chave : HomeStrings.notAvailable} | Cód: ${chave.cod.isNotEmpty ? chave.cod : HomeStrings.notAvailable}',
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
                  value: chave.id,
                  icon: Icons.fingerprint,
                ),
                if (chave.cod.isNotEmpty) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailCode,
                    value: chave.cod,
                    icon: Icons.qr_code,
                  ),
                ],
                if (chave.chave.isNotEmpty) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailKeyType,
                    value: chave.chave,
                    icon: Icons.tune,
                  ),
                ],
                const SizedBox(height: FieldSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailCoordinates,
                  value: '${chave.latitude.toStringAsFixed(6)}, ${chave.longitude.toStringAsFixed(6)}',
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
