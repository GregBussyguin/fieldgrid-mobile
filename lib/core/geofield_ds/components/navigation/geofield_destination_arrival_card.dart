import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

/// Componente do Design System exibido ao atingir uma parada ou o destino final da rota.
class GeofieldDestinationArrivalCard extends StatelessWidget {
  const GeofieldDestinationArrivalCard({
    super.key,
    required this.currentDestinationName,
    this.nextDestinationName,
    required this.onStartNextRoute,
    required this.onFinishNavigation,
  });

  final String? currentDestinationName;
  final String? nextDestinationName;
  final VoidCallback onStartNextRoute;
  final VoidCallback onFinishNavigation;

  @override
  Widget build(BuildContext context) {
    final copelColors = context.copelColors;
    final hasNext = nextDestinationName != null && nextDestinationName!.isNotEmpty;

    return Container(
      margin: const EdgeInsets.fromLTRB(
        CopelSpacings.spacingMd,
        0,
        CopelSpacings.spacingMd,
        CopelSpacings.spacingLg,
      ),
      padding: const EdgeInsets.all(CopelSpacings.spacingLg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusMd),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Cabeçalho de sucesso com título e nome do ponto
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: copelColors.primaryAction.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: copelColors.primaryAction,
                  size: CopelSizes.sizeLg,
                ),
              ),
              const SizedBox(width: CopelSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldLg(
                      text: hasNext ? 'Parada Alcançada!' : 'Destino Final Alcançado!',
                      context: context,
                      color: copelColors.textPrimary,
                    ),
                    const SizedBox(height: CopelSpacings.spacingXs),
                    CopelText.bodyMediumMd(
                      text: currentDestinationName ?? 'Destino',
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
          const SizedBox(height: CopelSpacings.spacingMd),

          if (hasNext) ...[
            // Próxima parada pendente na sequência
            Container(
              padding: const EdgeInsets.all(CopelSpacings.spacingSm),
              decoration: BoxDecoration(
                color: copelColors.borderLight.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusMd),
                border: Border.all(color: copelColors.borderLight),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.flag_outlined,
                    size: CopelSizes.sizeMd,
                    color: copelColors.primaryAction,
                  ),
                  const SizedBox(width: CopelSpacings.spacingSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CopelText.bodyRegularSm(
                          text: 'Próxima parada:',
                          context: context,
                          color: copelColors.textSecondary,
                        ),
                        CopelText.bodyBoldMd(
                          text: nextDestinationName!,
                          context: context,
                          color: copelColors.textPrimary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: CopelSpacings.spacingMd),

            // Botão Principal: Iniciar rota da próxima etapa
            CopelButtons.primary(
              label: 'Iniciar rota até $nextDestinationName',
              onPressed: onStartNextRoute,
            ),
            const SizedBox(height: CopelSpacings.spacingXs),

            // Botão Secundário: Encerrar Navegação
            TextButton(
              onPressed: onFinishNavigation,
              child: CopelText.bodyBoldMd(
                text: 'Encerrar navegação agora',
                context: context,
                color: copelColors.textSecondary,
              ),
            ),
          ] else ...[
            // Conclusão total do percurso
            CopelText.bodyRegularSm(
              text: 'Você concluiu todas as etapas planejadas deste trajeto com sucesso.',
              context: context,
              color: copelColors.textSecondary,
            ),
            const SizedBox(height: CopelSpacings.spacingMd),
            CopelButtons.primary(
              label: 'Concluir navegação',
              onPressed: onFinishNavigation,
            ),
          ],
        ],
      ),
    );
  }
}
