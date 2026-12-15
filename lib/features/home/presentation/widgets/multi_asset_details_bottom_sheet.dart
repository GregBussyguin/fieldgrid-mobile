import 'package:flutter/material.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/maps_viewmodel.dart';
import 'alimentador_details_bottom_sheet.dart';
import 'transformador_details_bottom_sheet.dart';
import 'chave_details_bottom_sheet.dart';
import 'subestacao_details_bottom_sheet.dart';
import 'capacitor_details_bottom_sheet.dart';
import 'uc_details_bottom_sheet.dart';

/// Widget de Bottom Sheet específico da feature Home para exibir ativos agrupados na mesma localização.
class MultiAssetDetailsBottomSheet extends StatelessWidget {
  final GroupedAssetsAtLocation grouped;
  final String primaryAssetType;
  final void Function(double lat, double lng)? onNavigateToLocation;

  const MultiAssetDetailsBottomSheet({
    super.key,
    required this.grouped,
    this.primaryAssetType = '',
    this.onNavigateToLocation,
  });

  @override
  Widget build(BuildContext context) {
    final List<GeofieldAssetTabItem> items = [];

    // 1. Transformadores
    for (int i = 0; i < grouped.transformadores.length; i++) {
      final t = grouped.transformadores[i];
      final title = grouped.transformadores.length == 1
          ? HomeStrings.transformadorModalTitle
          : (t.cod.isNotEmpty ? 'Transf. ${t.cod}' : '${HomeStrings.transformadorModalTitle} ${i + 1}');
      items.add(
        GeofieldAssetTabItem(
          title: title,
          badgeColor: GeofieldAssetColors.transformador,
          content: TransformadorDetailsBottomSheet(
            transformador: t,
            onNavigate: onNavigateToLocation != null
                ? () => onNavigateToLocation!(t.latitude, t.longitude)
                : null,
          ),
        ),
      );
    }

    // 2. Chaves
    for (int i = 0; i < grouped.chaves.length; i++) {
      final c = grouped.chaves[i];
      final title = grouped.chaves.length == 1
          ? HomeStrings.chaveModalTitle
          : (c.cod.isNotEmpty ? '${HomeStrings.chaveModalTitle} ${c.cod}' : '${HomeStrings.chaveModalTitle} ${i + 1}');
      items.add(
        GeofieldAssetTabItem(
          title: title,
          badgeColor: GeofieldAssetColors.chave,
          content: ChaveDetailsBottomSheet(
            chave: c,
            onNavigate: onNavigateToLocation != null
                ? () => onNavigateToLocation!(c.latitude, c.longitude)
                : null,
          ),
        ),
      );
    }

    // 3. Subestações
    for (int i = 0; i < grouped.subestacoes.length; i++) {
      final s = grouped.subestacoes[i];
      final title = grouped.subestacoes.length == 1
          ? HomeStrings.subestacaoModalTitle
          : '${HomeStrings.subestacaoModalTitle} ${i + 1}';
      items.add(
        GeofieldAssetTabItem(
          title: title,
          badgeColor: GeofieldAssetColors.subestacao,
          content: SubestacaoDetailsBottomSheet(
            subestacao: s,
            onNavigate: onNavigateToLocation != null
                ? () => onNavigateToLocation!(s.latitude, s.longitude)
                : null,
          ),
        ),
      );
    }

    // 4. Capacitores
    for (int i = 0; i < grouped.capacitores.length; i++) {
      final cap = grouped.capacitores[i];
      final title = grouped.capacitores.length == 1
          ? 'Capacitor'
          : 'Capacitor ${i + 1}';
      final geometry = cap['geometry'] as Map<String, dynamic>? ?? {};
      final coordinates = (geometry['coordinates'] as List?) ?? [0.0, 0.0];
      final double lng = coordinates.length >= 2
          ? (coordinates[0] as num).toDouble()
          : 0.0;
      final double lat = coordinates.length >= 2
          ? (coordinates[1] as num).toDouble()
          : 0.0;
      items.add(
        GeofieldAssetTabItem(
          title: title,
          badgeColor: GeofieldAssetColors.capacitor,
          content: CapacitorDetailsBottomSheet(
            capacitor: cap,
            onNavigate: onNavigateToLocation != null
                ? () => onNavigateToLocation!(lat, lng)
                : null,
          ),
        ),
      );
    }

    // 5. Postes e Outros Pontos
    for (int i = 0; i < grouped.postes.length; i++) {
      final p = grouped.postes[i];
      final isPoste = p.tipoPonto.toLowerCase().contains('poste');
      final labelType = isPoste ? HomeStrings.posteModalTitle : 'Ponto';
      final title = grouped.postes.length == 1
          ? labelType
          : (p.cod.isNotEmpty ? '$labelType ${p.cod}' : '$labelType ${i + 1}');
      items.add(
        GeofieldAssetTabItem(
          title: title,
          badgeColor: GeofieldAssetColors.poste,
          content: AlimentadorDetailsBottomSheet(
            alimentador: p,
            ucsFed: i == 0 ? grouped.ucs : const [],
            onNavigate: onNavigateToLocation != null
                ? () => onNavigateToLocation!(p.latitude, p.longitude)
                : null,
          ),
        ),
      );
    }

    // 6. UCs (se não houver postes)
    if (grouped.ucs.isNotEmpty && grouped.postes.isEmpty) {
      final firstUc = grouped.ucs.first;
      items.add(
        GeofieldAssetTabItem(
          title: '${grouped.ucs.length} UC(s)',
          badgeColor: GeofieldAssetColors.capacitor,
          content: UcDetailsBottomSheet(
            ucs: grouped.ucs,
            onNavigate: onNavigateToLocation != null
                ? () => onNavigateToLocation!(firstUc.latitude, firstUc.longitude)
                : null,
          ),
        ),
      );
    }

    int initialIndex = 0;
    if (primaryAssetType.isNotEmpty) {
      final foundIndex = items.indexWhere((item) {
        final titleLower = item.title.toLowerCase();
        return titleLower.startsWith(primaryAssetType.toLowerCase()) ||
            titleLower.contains(primaryAssetType.toLowerCase());
      });
      if (foundIndex != -1) {
        initialIndex = foundIndex;
      }
    }

    return GeofieldMultiAssetModal(
      items: items,
      initialIndex: initialIndex,
    );
  }
}
