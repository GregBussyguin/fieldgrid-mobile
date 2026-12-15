import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

/// Componente do Design System para exibição do card de manobra superior
/// durante a navegação interativa no mapa.
/// Toque no ícone da seta ou no card abre as direções detalhadas curva a curva.
class GeofieldNavigationManeuverCard extends StatelessWidget {
  const GeofieldNavigationManeuverCard({
    super.key,
    required this.instruction,
    required this.street,
    this.icon = Icons.turn_right_rounded,
    this.onTap,
    this.onClose,
  });

  final String instruction;
  final String street;
  final IconData icon;
  final VoidCallback? onTap;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final copelColors = context.copelColors;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: CopelSpacings.spacingMd,
        vertical: CopelSpacings.spacingXs,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusMd),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusMd),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusMd),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: CopelSpacings.spacingMd,
              vertical: CopelSpacings.spacingSm,
            ),
            child: Row(
              children: [
                // Ícone da seta de virada - toque abre o fluxo curva a curva
                InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: const EdgeInsets.all(CopelSpacings.spacingSm),
                    decoration: BoxDecoration(
                      color: copelColors.primaryAction.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: CopelSizes.sizeLg,
                      color: copelColors.primaryAction,
                    ),
                  ),
                ),
                const SizedBox(width: CopelSpacings.spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CopelText.bodyBoldLg(
                        text: instruction,
                        context: context,
                        color: copelColors.textPrimary,
                      ),
                      const SizedBox(height: CopelSpacings.spacing2xs),
                      CopelText.bodyRegularSm(
                        text: street,
                        context: context,
                        color: copelColors.textSecondary,
                      ),
                    ],
                  ),
                ),
                if (onClose != null)
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: copelColors.textSecondary,
                    ),
                    tooltip: 'Encerrar navegação',
                    onPressed: onClose,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
