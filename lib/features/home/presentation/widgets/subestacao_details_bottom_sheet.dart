import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
import 'package:fieldgrid_mobile/features/home/data/models/subestacao_model.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';

class SubestacaoDetailsBottomSheet extends StatelessWidget {
  final SubestacaoModel subestacao;
  final VoidCallback? onNavigate;

  const SubestacaoDetailsBottomSheet({
    super.key,
    required this.subestacao,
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
              Container(
                padding: const EdgeInsets.all(FieldSpacings.spacing2xs),
                decoration: BoxDecoration(
                  color: const Color(0xFF003366).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.add_circle_outline_sharp,
                  color: Color(0xFF003366),
                  size: FieldSizes.sizeLg,
                ),
              ),
              const SizedBox(width: FieldSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldText.bodyBoldMd(
                      text: subestacao.nome.isNotEmpty
                          ? subestacao.nome
                          : 'Subestação ${subestacao.id}',
                      context: context,
                      color: colors.textPrimary,
                    ),
                    FieldText.bodyRegularSm(
                      text: 'Operador: ${subestacao.operador} | Tensão: ${subestacao.tensao.isNotEmpty ? subestacao.tensao : HomeStrings.notInformed}',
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
                  label: HomeStrings.detailGisId,
                  value: subestacao.id,
                  icon: Icons.fingerprint,
                ),
                if (subestacao.nome.isNotEmpty) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailSubstationName,
                    value: subestacao.nome,
                    icon: Icons.business,
                  ),
                ],
                const SizedBox(height: FieldSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailOperator,
                  value: subestacao.operador,
                  icon: Icons.domain,
                ),
                const SizedBox(height: FieldSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailOperationalVoltage,
                  value: subestacao.tensao.isNotEmpty ? subestacao.tensao : HomeStrings.notInformed,
                  icon: Icons.electric_bolt_rounded,
                ),
                const SizedBox(height: FieldSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailCoordinates,
                  value: '${subestacao.latitude.toStringAsFixed(6)}, ${subestacao.longitude.toStringAsFixed(6)}',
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
