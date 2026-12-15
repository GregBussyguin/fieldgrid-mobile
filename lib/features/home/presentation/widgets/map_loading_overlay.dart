import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';

class MapLoadingOverlay extends StatelessWidget {
  const MapLoadingOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: CopelSpacings.spacingLg,
      left: CopelSpacings.spacingSm,
      child: Card(
        elevation: CopelSpacings.spacing2xs,
        child: Padding(
          padding: const EdgeInsets.all(CopelSpacings.spacingXs),
          child: Row(
            children: [
              CopelSpinner.small(),
              const SizedBox(width: CopelSpacings.spacingXs),
              CopelText.bodyRegularSm(
                text: HomeStrings.loadingAssets,
                context: context,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
