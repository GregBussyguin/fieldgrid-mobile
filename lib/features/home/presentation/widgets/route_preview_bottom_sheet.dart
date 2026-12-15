import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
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
    final fieldColors = context.fieldColors;
    final formattedTime = RouteFormattingUtils.formatDuration(
      routeDetails.totalDurationSeconds,
    );
    final formattedDistance = RouteFormattingUtils.formatDistance(
      routeDetails.totalDistanceMeters,
    );

    return Container(
      margin: const EdgeInsets.fromLTRB(
        FieldSpacings.spacingMd,
        0,
        FieldSpacings.spacingMd,
        FieldSpacings.spacingLg,
      ),
      padding: const EdgeInsets.fromLTRB(
        FieldSpacings.spacingLg,
        FieldSpacings.spacingXs,
        FieldSpacings.spacingLg,
        FieldSpacings.spacingMd,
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
              margin: const EdgeInsets.only(bottom: FieldSpacings.spacingSm),
              decoration: BoxDecoration(
                color: fieldColors.borderLight,
                borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadiusSm),
              ),
            ),
          ),

          // Título do Destino / Ativo
          Row(
            children: [
              Icon(
                Icons.place_rounded,
                color: fieldColors.primaryAction,
                size: 20,
              ),
              const SizedBox(width: FieldSpacings.spacingXs),
              Expanded(
                child: FieldText.bodyBoldMd(
                  text: destinationTitle.isNotEmpty
                      ? destinationTitle
                      : 'Rota para o Ativo',
                  context: context,
                  color: fieldColors.textPrimary,
                ),
              ),
            ],
          ),

          const SizedBox(height: FieldSpacings.spacingSm),

          // Métricas em Colunas (Tempo Aprox. e Distância Total)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldText.bodyBoldLg(
                      text: formattedTime,
                      context: context,
                      color: fieldColors.textPrimary,
                    ),
                    FieldText.bodyRegularSm(
                      text: 'Tempo Aprox.',
                      context: context,
                      color: fieldColors.textSecondary,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldText.bodyBoldLg(
                      text: formattedDistance,
                      context: context,
                      color: fieldColors.textPrimary,
                    ),
                    FieldText.bodyRegularSm(
                      text: 'Distância Total',
                      context: context,
                      color: fieldColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: FieldSpacings.spacingSm),
          Divider(height: 1, color: fieldColors.borderLight),
          const SizedBox(height: FieldSpacings.spacingXs),
          SizedBox(
            width: double.infinity,
            child: FieldButtons.primary(
              label: 'Iniciar navegação',
              onPressed: onStartNavigation,
            ),
          ),
        ],
      ),
    );
  }
}
