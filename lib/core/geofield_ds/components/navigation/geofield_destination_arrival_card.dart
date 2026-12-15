import 'package:field_ds/field_ds.dart';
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
    final fieldColors = context.fieldColors;
    final hasNext = nextDestinationName != null && nextDestinationName!.isNotEmpty;

    return Container(
      margin: const EdgeInsets.fromLTRB(
        FieldSpacings.spacingMd,
        0,
        FieldSpacings.spacingMd,
        FieldSpacings.spacingLg,
      ),
      padding: const EdgeInsets.all(FieldSpacings.spacingLg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadiusMd),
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
                  color: fieldColors.primaryAction.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: fieldColors.primaryAction,
                  size: FieldSizes.sizeLg,
                ),
              ),
              const SizedBox(width: FieldSpacings.spacingSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FieldText.bodyBoldLg(
                      text: hasNext ? 'Parada Alcançada!' : 'Destino Final Alcançado!',
                      context: context,
                      color: fieldColors.textPrimary,
                    ),
                    const SizedBox(height: FieldSpacings.spacingXs),
                    FieldText.bodyMediumMd(
                      text: currentDestinationName ?? 'Destino',
                      context: context,
                      color: fieldColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: FieldSpacings.spacingMd),
          Divider(height: 1, color: fieldColors.borderLight),
          const SizedBox(height: FieldSpacings.spacingMd),

          if (hasNext) ...[
            // Próxima parada pendente na sequência
            Container(
              padding: const EdgeInsets.all(FieldSpacings.spacingSm),
              decoration: BoxDecoration(
                color: fieldColors.borderLight.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadiusMd),
                border: Border.all(color: fieldColors.borderLight),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.flag_outlined,
                    size: FieldSizes.sizeMd,
                    color: fieldColors.primaryAction,
                  ),
                  const SizedBox(width: FieldSpacings.spacingSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FieldText.bodyRegularSm(
                          text: 'Próxima parada:',
                          context: context,
                          color: fieldColors.textSecondary,
                        ),
                        FieldText.bodyBoldMd(
                          text: nextDestinationName!,
                          context: context,
                          color: fieldColors.textPrimary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: FieldSpacings.spacingMd),

            // Botão Principal: Iniciar rota da próxima etapa
            FieldButtons.primary(
              label: 'Iniciar rota até $nextDestinationName',
              onPressed: onStartNextRoute,
            ),
            const SizedBox(height: FieldSpacings.spacingXs),

            // Botão Secundário: Encerrar Navegação
            TextButton(
              onPressed: onFinishNavigation,
              child: FieldText.bodyBoldMd(
                text: 'Encerrar navegação agora',
                context: context,
                color: fieldColors.textSecondary,
              ),
            ),
          ] else ...[
            // Conclusão total do percurso
            FieldText.bodyRegularSm(
              text: 'Você concluiu todas as etapas planejadas deste trajeto com sucesso.',
              context: context,
              color: fieldColors.textSecondary,
            ),
            const SizedBox(height: FieldSpacings.spacingMd),
            FieldButtons.primary(
              label: 'Concluir navegação',
              onPressed: onFinishNavigation,
            ),
          ],
        ],
      ),
    );
  }
}
