import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/home_bottom_sheets_extension.dart';

class UcDetailsBottomSheet extends StatelessWidget {
  final List<UcCuritibaModel> ucs;
  final String? searchedUcNumber;
  final VoidCallback? onNavigate;

  const UcDetailsBottomSheet({
    super.key,
    required this.ucs,
    this.searchedUcNumber,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;
    final bool isBuilding = ucs.length > 1;

    final String firstUc = ucs.first.isnUc;
    final String lastUc = ucs.last.isnUc;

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
                isBuilding ? Icons.apartment : Icons.location_on,
                color: colors.primaryAction,
                size: CopelSizes.sizeLg,
              ),
              const SizedBox(width: CopelSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldMd(
                      text: isBuilding
                          ? HomeStrings.buildingWithUcs(ucs.length)
                          : HomeStrings.ucLabel(firstUc),
                      context: context,
                      color: colors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: isBuilding
                          ? HomeStrings.ucRange(firstUc, lastUc)
                          : 'Tipo: ${ucs.first.tipo ?? HomeStrings.notInformed} | Regional: ${ucs.first.regional ?? HomeStrings.notAvailable}',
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
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 280),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: ucs.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: CopelSpacings.spacingXs),
              itemBuilder: (context, index) {
                final uc = ucs[index];
                final bool isSearched =
                    searchedUcNumber != null &&
                    (uc.isnUc == searchedUcNumber ||
                        uc.codLocal == searchedUcNumber);

                final cardWidget = Container(
                  padding: const EdgeInsets.all(CopelSpacings.spacingSm),
                  decoration: BoxDecoration(
                    color: isSearched
                        ? colors.primaryAction.withValues(alpha: 0.12)
                        : context.copelColors.lightBrandSurface,
                    borderRadius: BorderRadius.circular(
                      CopelBorderRadius.borderRadius2xs,
                    ),
                    border: isSearched
                        ? Border.all(
                            color: colors.primaryAction,
                            width: CopelSpacings.spacing3xs,
                          )
                        : Border.all(color: colors.borderLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CopelText.bodySemiBoldSm(
                                text: HomeStrings.ucLabel(uc.isnUc),
                                context: context,
                                color: colors.textPrimary,
                              ),
                              if (isSearched) ...[
                                const SizedBox(width: CopelSpacings.spacingXs),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: CopelSpacings.spacing2xs,
                                    vertical: CopelSpacings.spacing3xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.primaryAction,
                                    borderRadius: BorderRadius.circular(
                                      CopelBorderRadius.borderRadius2xs,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.stars,
                                        size: CopelSizes.size2xs,
                                        color: colors.pageSurface,
                                      ),
                                      const SizedBox(
                                        width: CopelSpacings.spacing3xs,
                                      ),
                                      CopelText.bodyRegularSm(
                                        text: HomeStrings.searchedBadge,
                                        context: context,
                                        color: colors.pageSurface,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (uc.tipo != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: CopelSpacings.spacingXs,
                                    vertical: CopelSpacings.spacing2xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.primaryAction.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      CopelBorderRadius.borderRadius2xs,
                                    ),
                                  ),
                                  child: CopelText.bodyRegularSm(
                                    text: uc.tipo!,
                                    context: context,
                                    color: colors.primaryAction,
                                  ),
                                ),
                              if (isBuilding) ...[
                                const SizedBox(width: CopelSpacings.spacingXs),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: colors.textTertiary,
                                  size: CopelSizes.sizeSm,
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: CopelSpacings.spacing2xs),
                      if (uc.nomeCliente != null && uc.nomeCliente!.isNotEmpty) ...[
                        Row(
                          children: [
                            Icon(
                              Icons.person_outline_rounded,
                              size: CopelSizes.sizeXs,
                              color: colors.primaryAction,
                            ),
                            const SizedBox(width: CopelSpacings.spacing2xs),
                            Expanded(
                              child: CopelText.bodySemiBoldSm(
                                text: uc.nomeCliente!,
                                context: context,
                                color: colors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: CopelSpacings.spacing3xs),
                      ],
                      if (uc.cpfCnpj != null && uc.cpfCnpj!.isNotEmpty) ...[
                        Row(
                          children: [
                            Icon(
                              Icons.badge_outlined,
                              size: CopelSizes.sizeXs,
                              color: colors.textTertiary,
                            ),
                            const SizedBox(width: CopelSpacings.spacing2xs),
                            CopelText.bodyRegularSm(
                              text: 'CPF/CNPJ: ${uc.cpfCnpj}',
                              context: context,
                              color: colors.textSecondary,
                            ),
                          ],
                        ),
                        const SizedBox(height: CopelSpacings.spacing3xs),
                      ],
                      if (uc.endereco != null && uc.endereco!.isNotEmpty) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: CopelSizes.sizeXs,
                              color: colors.textTertiary,
                            ),
                            const SizedBox(width: CopelSpacings.spacing2xs),
                            Expanded(
                              child: CopelText.bodyRegularSm(
                                text: '${uc.endereco}${uc.bairro != null && uc.bairro!.isNotEmpty ? " - ${uc.bairro}" : ""}',
                                context: context,
                                color: colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: CopelSpacings.spacing3xs),
                      ],
                      if (uc.codLocal != null && uc.codLocal!.isNotEmpty) ...[
                        Row(
                          children: [
                            Icon(
                              Icons.alt_route,
                              size: CopelSizes.sizeXs,
                              color: colors.textTertiary,
                            ),
                            const SizedBox(width: CopelSpacings.spacing2xs),
                            Expanded(
                              child: CopelText.bodyRegularSm(
                                text:
                                    'Circuito / Cód. Local: ${uc.codLocal}${uc.regional != null ? " | Regional: ${uc.regional}" : ""}',
                                context: context,
                                color: colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: CopelSpacings.spacing3xs),
                      ],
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
                              uc.latitude.toStringAsFixed(5),
                              uc.longitude.toStringAsFixed(5),
                            ),
                            context: context,
                            color: colors.textTertiary,
                          ),
                          if (uc.regional != null &&
                              uc.regional!.isNotEmpty) ...[
                            const SizedBox(width: CopelSpacings.spacingSm),
                            CopelText.bodyRegularSm(
                              text: '• Regional: ${uc.regional}',
                              context: context,
                              color: colors.textTertiary,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                );

                if (!isBuilding) {
                  return cardWidget;
                }

                return InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                    context.showUcDetails(
                      [uc],
                      onNavigate: onNavigate,
                    );
                  },
                  borderRadius: BorderRadius.circular(
                    CopelBorderRadius.borderRadius2xs,
                  ),
                  child: cardWidget,
                );
              },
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
