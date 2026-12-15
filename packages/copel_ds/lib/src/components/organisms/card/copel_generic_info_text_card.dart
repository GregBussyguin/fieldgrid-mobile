import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelGenericInfoTextCard extends StatelessWidget {
  const CopelGenericInfoTextCard({
    required this.icon,
    required this.text,
    super.key,
  });
  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(CopelSpacings.spacingSm),
      decoration: BoxDecoration(
        color: context.copelColors.pageSurface,
        borderRadius: BorderRadius.circular(CopelSpacings.spacing2xs),
        border: Border.all(
          color: context.copelColors.borderNeutral,
        ),
      ),
      child: Row(
        children: [
          Container(
            height: CopelSizes.size3xl,
            width: CopelSizes.size3xl,
            decoration: BoxDecoration(
              color: context.copelColors.primaryAction,
              borderRadius: BorderRadius.circular(360),
            ),
            child: Center(
              child: SizedBox(
                height: CopelSizes.sizeXl,
                width: CopelSizes.sizeXl,
                child: ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                  child: icon,
                ),
              ),
            ),
          ),
          const SizedBox(width: CopelSpacings.spacingXs),
          Expanded(
            child: CopelText.bodyRegularMd(
              text: text,
              context: context,
              color: context.copelColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
