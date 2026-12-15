import 'package:flutter/material.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';

class MapSideDockWidget extends StatelessWidget {
  const MapSideDockWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.fieldColors;

    return FloatingSideDock(
      topOffset: 120.0,
      items: [
        SideDockItem(
          icon: FieldIconsSvg.pranchetaRelatorio(color: colors.primaryAction),
          label: 'NVT',
          onTap: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('teste1')));
          },
        ),
        SideDockItem(
          icon: FieldIconsSvg.loopRefresh(color: colors.primaryAction),
          label: 'PCM',
          onTap: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('teste2')));
          },
        ),
        SideDockItem(
          icon: FieldIconsSvg.toolFerramentaFixConsertarReparo(
            color: colors.primaryAction,
          ),
          label: 'PBO',
          onTap: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('teste3')));
          },
        ),
      ],
    );
  }
}
