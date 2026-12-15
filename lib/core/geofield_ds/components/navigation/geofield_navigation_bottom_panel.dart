import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';
import '../../theme/geofield_asset_colors.dart';

/// Componente do Design System para exibição das métricas de rota na base do mapa
/// durante a navegação.
/// Alinhamento: 3 Colunas superiores (Tempo, ETA e Distância) e linha inferior
/// abaixo do divisor contendo Indicador de Tráfego e Botão 'Encerrar navegação'.
class GeofieldNavigationBottomPanel extends StatelessWidget {
  const GeofieldNavigationBottomPanel({
    super.key,
    this.eta,
    required this.timeRemaining,
    required this.distanceRemaining,
    this.trafficScore = 3,
    this.onExit,
  });

  final String? eta;
  final String timeRemaining;
  final String distanceRemaining;
  final int trafficScore;
  final VoidCallback? onExit;

  @override
  Widget build(BuildContext context) {
    final copelColors = context.copelColors;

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
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusMd),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle indicador superior
          Container(
            width: 36,
            height: 4,
            margin: const EdgeInsets.only(bottom: CopelSpacings.spacingMd),
            decoration: BoxDecoration(
              color: copelColors.borderLight,
              borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusSm),
            ),
          ),

          // Linha Superior: 3 Colunas (Tempo, ETA, Distância)
          Row(
            children: [
              // Coluna 1: Tempo restante
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldLg(
                      text: timeRemaining,
                      context: context,
                      color: copelColors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: 'tempo restante',
                      context: context,
                      color: copelColors.textSecondary,
                    ),
                  ],
                ),
              ),

              // Coluna 2: ETA (Horário Previsto)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CopelText.bodyBoldLg(
                      text: eta ?? '--',
                      context: context,
                      color: copelColors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: 'chegada (ETA)',
                      context: context,
                      color: copelColors.textSecondary,
                    ),
                  ],
                ),
              ),

              // Coluna 3: Distância restante (Km)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CopelText.bodyBoldLg(
                      text: distanceRemaining,
                      context: context,
                      color: copelColors.textPrimary,
                    ),
                    CopelText.bodyRegularSm(
                      text: 'distância restante',
                      context: context,
                      color: copelColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: CopelSpacings.spacingMd),
          Divider(height: 1, color: copelColors.borderLight),
          const SizedBox(height: CopelSpacings.spacingSm),

          // Linha Inferior (Abaixo do divisor): Tráfego à esquerda e Encerrar Navegação à direita
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Tráfego
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CopelText.bodyRegularSm(
                    text: 'Tráfego ',
                    context: context,
                    color: copelColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  ...List.generate(4, (index) {
                    final isActive = index < trafficScore;
                    return Container(
                      margin: const EdgeInsets.only(right: 3),
                      width: 12,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isActive
                            ? copelColors.primaryAction
                            : copelColors.borderLight,
                        borderRadius: BorderRadius.circular(
                          CopelBorderRadius.borderRadiusSm,
                        ),
                      ),
                    );
                  }),
                ],
              ),

              // Botão Encerrar navegação
              if (onExit != null)
                TextButton(
                  onPressed: onExit,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: CopelText.bodySemiBoldSm(
                    text: 'Encerrar navegação',
                    context: context,
                    color: GeofieldAssetColors.chave,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
