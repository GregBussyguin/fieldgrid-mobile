import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/maps_viewmodel.dart';

class MapLayersBottomSheet extends ConsumerWidget {
  const MapLayersBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showSubestations = ref.watch(
      mapsViewModelProvider.select((s) => s.showSubestations),
    );
    final showChaves = ref.watch(
      mapsViewModelProvider.select((s) => s.showChaves),
    );
    final showTransformadores = ref.watch(
      mapsViewModelProvider.select((s) => s.showTransformadores),
    );
    final showPostes = ref.watch(
      mapsViewModelProvider.select((s) => s.showPostes),
    );
    final notifier = ref.read(mapsViewModelProvider.notifier);

    return Container(
      padding: const EdgeInsets.all(FieldSpacings.spacingLg),
      decoration: BoxDecoration(
        color: context.fieldColors.pageSurface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FieldBorderRadius.borderRadiusMd),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. CAMADA DE SUBESTAÇÕES (SE)
          _LayerSwitchTile(
            title: HomeStrings.layerSubestacoesTitle,
            subtitle: HomeStrings.layerSubestacoesSubtitle,
            icon: FieldIconsSvg.caminhaoServicoTecnico(
              color: context.assetSubestacaoColor,
              size: FieldSizes.sizeLg,
            ),
            value: showSubestations,
            onChanged: (_) => notifier.toggleSubestations(),
          ),

          // 3. CAMADA DE CHAVES (C)
          _LayerSwitchTile(
            title: HomeStrings.layerChavesTitle,
            subtitle: HomeStrings.layerChavesSubtitle,
            icon: FieldIconsSvg.toolFerramentaFixConsertarReparo(
              color: context.assetChaveColor,
              size: FieldSizes.sizeLg,
            ),
            value: showChaves,
            onChanged: (_) => notifier.toggleChaves(),
          ),

          // 4. CAMADA DE TRANSFORMADORES / POSTOS (T)
          _LayerSwitchTile(
            title: HomeStrings.layerTransformadoresTitle,
            subtitle: HomeStrings.layerTransformadoresSubtitle,
            icon: FieldIconsSvg.loopRefresh(
              color: context.assetTransformadorColor,
              size: FieldSizes.sizeLg,
            ),
            value: showTransformadores,
            onChanged: (_) => notifier.toggleTransformadores(),
          ),

          // 5. CAMADA DE POSTES DO PARANÁ (P)
          _LayerSwitchTile(
            title: HomeStrings.layerPostesTitle,
            subtitle: HomeStrings.layerPostesSubtitle,
            icon: FieldIconsSvg.posteLuzIluminacaoPublica(
              color: context.assetPosteColor,
              size: FieldSizes.sizeLg,
            ),
            value: showPostes,
            onChanged: (_) => notifier.togglePostes(),
          ),

          const SizedBox(height: FieldSpacings.spacingMd),
        ],
      ),
    );
  }
}

class _LayerSwitchTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _LayerSwitchTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: FieldSpacings.spacingXs),
      child: Row(
        children: [
          SizedBox(
            width: FieldSizes.sizeLg,
            height: FieldSizes.sizeLg,
            child: icon,
          ),
          const SizedBox(width: FieldSpacings.spacingSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldText.bodyBoldMd(
                  text: title,
                  context: context,
                  color: context.fieldColors.textPrimary,
                ),
                FieldText.bodyRegularSm(
                  text: subtitle,
                  context: context,
                  color: context.fieldColors.textTertiary,
                ),
              ],
            ),
          ),
          FieldSwitch.medium(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
