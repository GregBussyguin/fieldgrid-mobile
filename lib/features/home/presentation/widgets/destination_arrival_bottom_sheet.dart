import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';

class DestinationArrivalBottomSheet extends StatelessWidget {
  final String destinationTitle;
  final VoidCallback onDismiss;

  const DestinationArrivalBottomSheet({
    super.key,
    required this.destinationTitle,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Container(
      padding: const EdgeInsets.all(CopelSpacings.spacingLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(CopelSpacings.spacingMd),
            decoration: BoxDecoration(
              color: colors.primaryAction.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle_rounded,
              color: colors.primaryAction,
              size: 48,
            ),
          ),
          const SizedBox(height: CopelSpacings.spacingMd),
          CopelText.bodyBoldLg(
            text: 'Você chegou ao destino!',
            context: context,
            color: colors.textPrimary,
          ),
          const SizedBox(height: CopelSpacings.spacingXs),
          CopelText.bodyMediumMd(
            text: destinationTitle.isNotEmpty
                ? destinationTitle
                : 'Você está no local de atendimento.',
            context: context,
            color: colors.textSecondary,
          ),
          const SizedBox(height: CopelSpacings.spacingLg),
          SizedBox(
            width: double.infinity,
            child: CopelButtons.primary(
              label: 'Concluir',
              onPressed: onDismiss,
            ),
          ),
        ],
      ),
    );
  }
}
