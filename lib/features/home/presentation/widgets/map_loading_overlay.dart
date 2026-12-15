import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';

class MapLoadingOverlay extends StatelessWidget {
  const MapLoadingOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: FieldSpacings.spacingLg,
      left: FieldSpacings.spacingSm,
      child: Card(
        elevation: FieldSpacings.spacing2xs,
        child: Padding(
          padding: const EdgeInsets.all(FieldSpacings.spacingXs),
          child: Row(
            children: [
              FieldSpinner.small(),
              const SizedBox(width: FieldSpacings.spacingXs),
              FieldText.bodyRegularSm(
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
