import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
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
              Container(
                padding: const EdgeInsets.all(CopelSpacings.spacing2xs),
                decoration: BoxDecoration(
                  color: const Color(0xFF003366).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.add_circle_outline_sharp,
                  color: Color(0xFF003366),
                  size: CopelSizes.sizeLg,
                ),
              ),
              const SizedBox(width: CopelSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldMd(
                      text: subestacao.nome.isNotEmpty
                          ? subestacao.nome
                          : 'Subestação ${subestacao.id}',
                      context: context,
                      color: colors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: 'Operador: ${subestacao.operador} | Tensão: ${subestacao.tensao.isNotEmpty ? subestacao.tensao : HomeStrings.notInformed}',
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
                  label: HomeStrings.detailGisId,
                  value: subestacao.id,
                  icon: Icons.fingerprint,
                ),
                if (subestacao.nome.isNotEmpty) ...[
                  const SizedBox(height: CopelSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailSubstationName,
                    value: subestacao.nome,
                    icon: Icons.business,
                  ),
                ],
                const SizedBox(height: CopelSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailOperator,
                  value: subestacao.operador,
                  icon: Icons.domain,
                ),
                const SizedBox(height: CopelSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailOperationalVoltage,
                  value: subestacao.tensao.isNotEmpty ? subestacao.tensao : HomeStrings.notInformed,
                  icon: Icons.electric_bolt_rounded,
                ),
                const SizedBox(height: CopelSpacings.spacing2xs),
                _DetailRow(
                  label: HomeStrings.detailCoordinates,
                  value: '${subestacao.latitude.toStringAsFixed(6)}, ${subestacao.longitude.toStringAsFixed(6)}',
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
