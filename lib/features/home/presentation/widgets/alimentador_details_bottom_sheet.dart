import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
import 'package:fieldgrid_mobile/features/home/data/models/alimentador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/home_bottom_sheets_extension.dart';

class AlimentadorDetailsBottomSheet extends StatelessWidget {
  final AlimentadorModel alimentador;
  final List<UcCuritibaModel> ucsFed;
  final VoidCallback? onNavigate;
  final void Function(UcCuritibaModel uc)? onNavigateToUc;

  const AlimentadorDetailsBottomSheet({
    super.key,
    required this.alimentador,
    this.ucsFed = const [],
    this.onNavigate,
    this.onNavigateToUc,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.fieldColors;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: FieldSpacings.spacingMd,
        vertical: FieldSpacings.spacingSm,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.vertical_align_bottom_rounded,
                  color: const Color(0xFF15803D),
                  size: FieldSizes.sizeLg,
                ),
                const SizedBox(width: FieldSpacings.spacingSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FieldText.bodyBoldMd(
                        text: alimentador.tipoPonto.toLowerCase() == 'poste'
                            ? 'Poste ${alimentador.cod.isNotEmpty ? alimentador.cod : alimentador.id}'
                            : (alimentador.nomeAlimentador.isNotEmpty
                                ? 'Alimentador ${alimentador.nomeAlimentador}'
                                : 'Ponto ${alimentador.cod}'),
                        context: context,
                        color: colors.textPrimary,
                      ),
                      FieldText.bodyRegularSm(
                        text: 'Alimentador: ${alimentador.nomeAlimentador.isNotEmpty ? alimentador.nomeAlimentador : HomeStrings.notAvailable} | Cód: ${alimentador.cod.isNotEmpty ? alimentador.cod : HomeStrings.notAvailable}',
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
                    value: alimentador.id,
                    icon: Icons.fingerprint,
                  ),
                  if (alimentador.cod.isNotEmpty) ...[
                    const SizedBox(height: FieldSpacings.spacing2xs),
                    _DetailRow(
                      label: HomeStrings.detailCode,
                      value: alimentador.cod,
                      icon: Icons.qr_code,
                    ),
                  ],
                  if (alimentador.nomeAlimentador.isNotEmpty) ...[
                    const SizedBox(height: FieldSpacings.spacing2xs),
                    _DetailRow(
                      label: HomeStrings.detailFeeder,
                      value: alimentador.nomeAlimentador,
                      icon: Icons.alt_route,
                    ),
                  ],
                  if (alimentador.tipoPonto.isNotEmpty) ...[
                    const SizedBox(height: FieldSpacings.spacing2xs),
                    _DetailRow(
                      label: HomeStrings.detailPointType,
                      value: alimentador.tipoPonto,
                      icon: Icons.place,
                    ),
                  ],
                  if (alimentador.paramPhone.isNotEmpty) ...[
                    const SizedBox(height: FieldSpacings.spacing2xs),
                    _DetailRow(
                      label: HomeStrings.detailParameter,
                      value: alimentador.paramPhone,
                      icon: Icons.info_outline,
                    ),
                  ],
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  _DetailRow(
                    label: HomeStrings.detailCoordinates,
                    value: '${alimentador.latitude.toStringAsFixed(6)}, ${alimentador.longitude.toStringAsFixed(6)}',
                    icon: Icons.map,
                  ),
                ],
              ),
            ),

            const SizedBox(height: FieldSpacings.spacingMd),

            // SESSÃO DE UCS ALIMENTADAS
            Row(
              children: [
                const Icon(
                  Icons.power,
                  color: Color(0xFF15803D),
                  size: 20,
                ),
                const SizedBox(width: FieldSpacings.spacingXs),
                FieldText.bodyBoldMd(
                  text: HomeStrings.fedUcsCount(ucsFed.length),
                  context: context,
                  color: colors.textPrimary,
                ),
              ],
            ),
            const SizedBox(height: FieldSpacings.spacingXs),

            if (ucsFed.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: FieldSpacings.spacingSm),
                child: FieldText.bodyRegularSm(
                  text: HomeStrings.detailNotMappedUcs,
                  context: context,
                  color: colors.textTertiary,
                ),
              )
            else
              Material(
                color: context.fieldColors.pageSurface,
                borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadius2xs),
                clipBehavior: Clip.antiAlias,
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 220),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadius2xs),
                    border: Border.all(color: colors.borderLight),
                  ),
                  child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: ucsFed.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final uc = ucsFed[index];
                    return ListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: FieldSpacings.spacingSm,
                        vertical: FieldSpacings.spacing2xs,
                      ),
                      leading: Icon(
                        uc.tipo?.toLowerCase() == 'residencial'
                            ? Icons.home_rounded
                            : Icons.business_rounded,
                        color: colors.primaryAction,
                        size: 20,
                      ),
                      title: FieldText.bodySemiBoldSm(
                        text: HomeStrings.ucLabel(uc.isnUc),
                        context: context,
                        color: colors.textPrimary,
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (uc.nomeCliente != null && uc.nomeCliente!.isNotEmpty) ...[
                            FieldText.bodyMediumSm(
                              text: uc.nomeCliente!,
                              context: context,
                              color: colors.textPrimary,
                            ),
                            const SizedBox(height: FieldSpacings.spacing3xs),
                          ],
                          if (uc.endereco != null && uc.endereco!.isNotEmpty) ...[
                            FieldText.bodyRegularSm(
                              text: '${uc.endereco}${uc.bairro != null && uc.bairro!.isNotEmpty ? " - ${uc.bairro}" : ""}',
                              context: context,
                              color: colors.textSecondary,
                            ),
                            const SizedBox(height: FieldSpacings.spacing3xs),
                          ],
                          FieldText.bodyRegularSm(
                            text: 'Circuito: ${uc.codLocal ?? HomeStrings.notInformed} | Tipo: ${uc.tipo ?? HomeStrings.notInformed}${uc.regional != null ? " | Reg: ${uc.regional}" : ""}',
                            context: context,
                            color: colors.textTertiary,
                          ),
                        ],
                      ),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: colors.textTertiary,
                        size: FieldSizes.sizeSm,
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        context.showUcDetails(
                          [uc],
                          onNavigate: () {
                            if (onNavigateToUc != null) {
                              onNavigateToUc!(uc);
                            } else if (onNavigate != null) {
                              onNavigate!();
                            }
                          },
                        );
                      },
                    );
                  },
                ),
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
