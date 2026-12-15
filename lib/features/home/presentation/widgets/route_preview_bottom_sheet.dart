import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/route_details_entity.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/route_formatting_utils.dart';


class GeofieldRoutePreviewPanel extends StatelessWidget {
  final String destinationTitle;
  final RouteDetailsEntity routeDetails;
  final VoidCallback onStartNavigation;
  final VoidCallback onCancel;

  const GeofieldRoutePreviewPanel({
    super.key,
    required this.destinationTitle,
    required this.routeDetails,
    required this.onStartNavigation,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final copelColors = context.copelColors;
    final formattedTime = RouteFormattingUtils.formatDuration(
      routeDetails.totalDurationSeconds,
    );
    final formattedDistance = RouteFormattingUtils.formatDistance(
      routeDetails.totalDistanceMeters,
    );

    return Container(
      margin: const EdgeInsets.fromLTRB(
        CopelSpacings.spacingMd,
        0,
        CopelSpacings.spacingMd,
        CopelSpacings.spacingLg,
      ),
      padding: const EdgeInsets.fromLTRB(
        CopelSpacings.spacingLg,
        CopelSpacings.spacingXs,
        CopelSpacings.spacingLg,
        CopelSpacings.spacingMd,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Indicator de topo
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: CopelSpacings.spacingSm),
              decoration: BoxDecoration(
                color: copelColors.borderLight,
                borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusSm),
              ),
            ),
          ),

          // Título do Destino / Ativo
          Row(
            children: [
              Icon(
                Icons.place_rounded,
                color: copelColors.primaryAction,
                size: 20,
              ),
              const SizedBox(width: CopelSpacings.spacingXs),
              Expanded(
                child: CopelText.bodyBoldMd(
                  text: destinationTitle.isNotEmpty
                      ? destinationTitle
                      : 'Rota para o Ativo',
                  context: context,
                  color: copelColors.textPrimary,
                ),
              ),
            ],
          ),

          const SizedBox(height: CopelSpacings.spacingSm),

          // Métricas em Colunas (Tempo Aprox. e Distância Total)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldLg(
                      text: formattedTime,
                      context: context,
                      color: copelColors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: 'Tempo Aprox.',
                      context: context,
                      color: copelColors.textSecondary,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldLg(
                      text: formattedDistance,
                      context: context,
                      color: copelColors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: 'Distância Total',
                      context: context,
                      color: copelColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: CopelSpacings.spacingSm),
          Divider(height: 1, color: copelColors.borderLight),
          const SizedBox(height: CopelSpacings.spacingXs),
          SizedBox(
            width: double.infinity,
            child: CopelButtons.primary(
              label: 'Iniciar navegação',
              onPressed: onStartNavigation,
            ),
          ),
        ],
      ),
    );
  }
}
