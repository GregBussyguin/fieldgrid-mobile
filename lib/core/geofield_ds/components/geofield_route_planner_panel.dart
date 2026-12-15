import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
import '../theme/geofield_asset_colors.dart';

/// Painel de planejamento de rota multipontos no estilo Google Maps.
/// Alinhamento dos marcadores visuais (origem, paradas, destino) com cada campo de busca.
class GeofieldRoutePlannerPanel extends StatelessWidget {
  final List<TextEditingController> routeControllers;
  final VoidCallback onAddWaypoint;
  final Function(int index) onRemoveWaypoint;
  final VoidCallback onSwapOriginDestination;
  final VoidCallback onTraceRoute;
  final VoidCallback onClearRoute;
  final Function(int index) onFieldTapped;
  final VoidCallback onClose;
  final VoidCallback? onResetOriginToGps;

  const GeofieldRoutePlannerPanel({
    super.key,
    required this.routeControllers,
    required this.onAddWaypoint,
    required this.onRemoveWaypoint,
    required this.onSwapOriginDestination,
    required this.onTraceRoute,
    required this.onClearRoute,
    required this.onFieldTapped,
    required this.onClose,
    this.onResetOriginToGps,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.fieldColors;
    final count = routeControllers.length;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(FieldSpacings.spacingMd),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadiusMd),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header do Painel (Título, Botão Inverter e Botão Fechar)
          Row(
            children: [
              Icon(
                Icons.alt_route_rounded,
                color: colors.primaryAction,
                size: 20,
              ),
              const SizedBox(width: FieldSpacings.spacingXs),
              FieldText.bodySemiBoldSm(
                text: 'Traçar Rota',
                context: context,
                color: colors.textPrimary,
              ),
              const Spacer(),
              Tooltip(
                message: 'Inverter Origem e Destino',
                child: IconButton(
                  icon: Icon(
                    Icons.swap_vert,
                    size: 20,
                    color: colors.primaryAction,
                  ),
                  onPressed: onSwapOriginDestination,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                ),
              ),
            ],
          ),

          const SizedBox(height: FieldSpacings.spacing2xs),

          // Lista de Campos com Conector Visual perfeitamente alinhado por linha
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 150),
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(count, (index) {
                  final isOrigin = index == 0;
                  final isDestination = index == count - 1;
                  final isStop = !isOrigin && !isDestination;

                  String placeholder = 'Sua localização, TR-102, etc.';
                  if (isDestination) {
                    placeholder = 'Destino (ex: CH-55, TR-102 ou lat, lng)';
                  } else if (isStop) {
                    placeholder = 'Parada $index (ex: TR-102 ou lat, lng)';
                  }

                  Widget? leftIcon;
                  Color dotColor = GeofieldAssetColors.poste;

                  if (isOrigin) {
                    dotColor = GeofieldAssetColors.poste; // Verde
                    leftIcon = Icon(
                      Icons.my_location,
                      color: GeofieldAssetColors.poste,
                      size: 16,
                    );
                  } else if (isDestination) {
                    dotColor = GeofieldAssetColors.chave; // Vermelho
                    leftIcon = Icon(
                      Icons.location_on,
                      color: GeofieldAssetColors.chave,
                      size: 16,
                    );
                  } else {
                    dotColor = GeofieldAssetColors.subestacao; // Laranja
                    leftIcon = Icon(
                      Icons.pin_drop,
                      color: GeofieldAssetColors.subestacao,
                      size: 16,
                    );
                  }

                  return Padding(
                    key: ValueKey(routeControllers[index]),
                    padding: const EdgeInsets.only(bottom: 2.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Conector Visual Vertical
                        SizedBox(
                          width: 14,
                          height: 36,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  width: 2,
                                  color: index > 0
                                      ? colors.borderNeutral
                                      : Colors.transparent,
                                ),
                              ),
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: dotColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 1.5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: dotColor.withValues(alpha: 0.4),
                                      blurRadius: 3,
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  width: 2,
                                  color: index < count - 1
                                      ? colors.borderNeutral
                                      : Colors.transparent,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4.0),

                        // Campo de Texto com escuta de Foco e digitação
                        Expanded(
                          child: Focus(
                            onFocusChange: (hasFocus) {
                              if (hasFocus) {
                                onFieldTapped(index);
                              }
                            },
                            child: FieldTextField.regular(
                              label: '',
                              controller: routeControllers[index],
                              placeholder: placeholder,
                              leftIcon: leftIcon,
                              onChanged: (_) => onFieldTapped(index),
                              onSubmitted: (_) => onFieldTapped(index),
                            ),
                          ),
                        ),

                        // Botão Remover (Disponível se houver mais de 2 campos e não for Origem)
                        if (count > 2 && !isOrigin) ...[
                          const SizedBox(width: 2.0),
                          IconButton(
                            icon: Icon(
                              Icons.close,
                              size: 16,
                              color: colors.textSecondary,
                            ),
                            onPressed: () => onRemoveWaypoint(index),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 24,
                              minHeight: 24,
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),

          const SizedBox(height: 2.0),

          // Botões Auxiliares (+ Adicionar parada / Usar Meu GPS)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (count < 8)
                InkWell(
                  onTap: onAddWaypoint,
                  borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadius2xs),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 2.0,
                      horizontal: FieldSpacings.spacing2xs,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add, size: 16, color: colors.primaryAction),
                        const SizedBox(width: 4),
                        FieldText.bodyRegularSm(
                          text: 'Adicionar parada',
                          context: context,
                          color: colors.primaryAction,
                        ),
                      ],
                    ),
                  ),
                ),
              if (onResetOriginToGps != null &&
                  routeControllers[0].text.trim() != 'Sua localização')
                InkWell(
                  onTap: onResetOriginToGps,
                  borderRadius: BorderRadius.circular(FieldBorderRadius.borderRadius2xs),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 2.0,
                      horizontal: FieldSpacings.spacing2xs,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.gps_fixed, size: 14, color: colors.primaryAction),
                        const SizedBox(width: 4),
                        FieldText.bodyRegularSm(
                          text: 'Usar Meu GPS',
                          context: context,
                          color: colors.primaryAction,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: FieldSpacings.spacingXs),

          // Rodapé de Ações (Traçar Rota | Limpar)
          Row(
            children: [
              Expanded(
                child: FieldButtons.primary(
                  label: 'Traçar Rota',
                  onPressed: onTraceRoute,
                ),
              ),
              const SizedBox(width: FieldSpacings.spacingXs),
              FieldButtons.tertiary(
                label: 'Limpar',
                onPressed: onClearRoute,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
