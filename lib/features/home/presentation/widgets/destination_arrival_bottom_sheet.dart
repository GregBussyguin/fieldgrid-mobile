import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';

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
    final colors = context.fieldColors;

    return Container(
      padding: const EdgeInsets.all(FieldSpacings.spacingLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(FieldSpacings.spacingMd),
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
          const SizedBox(height: FieldSpacings.spacingMd),
          FieldText.bodyBoldLg(
            text: 'Você chegou ao destino!',
            context: context,
            color: colors.textPrimary,
          ),
          const SizedBox(height: FieldSpacings.spacingXs),
          FieldText.bodyMediumMd(
            text: destinationTitle.isNotEmpty
                ? destinationTitle
                : 'Você está no local de atendimento.',
            context: context,
            color: colors.textSecondary,
          ),
          const SizedBox(height: FieldSpacings.spacingLg),
          SizedBox(
            width: double.infinity,
            child: FieldButtons.primary(
              label: 'Concluir',
              onPressed: onDismiss,
            ),
          ),
        ],
      ),
    );
  }
}
