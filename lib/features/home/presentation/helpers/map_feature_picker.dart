import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/chave_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/transformador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/alimentador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/subestacao_model.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/uc_curitiba_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/chaves_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/transformador_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/alimentador_repository.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/maps_viewmodel.dart';

abstract class MapFeaturePicker {
  static String _getPropVal(Map<String, dynamic> props, List<String> candidateKeys) {
    for (final key in candidateKeys) {
      final keyLower = key.toLowerCase();
      for (final entry in props.entries) {
        if (entry.key.toLowerCase() == keyLower &&
            entry.value != null &&
            entry.value.toString().trim().isNotEmpty) {
          return entry.value.toString().trim();
        }
      }
    }
    return '';
  }

  static Future<GroupedAssetsAtLocation> queryAssetsAtPoint({
    required MapLibreMapController mapController,
    required math.Point<double> point,
    required LatLng latLng,
    required double devicePixelRatio,
    required WidgetRef ref,
  }) async {
    final mapsState = ref.read(mapsViewModelProvider);

    final validExistingLayers = <String>[
      "subestacoes-circle-layer",
      "subestacoes-layer",
      "chaves-circle-layer",
      "chaves-layer",
      "transformadores-circle-layer",
      "transformadores-layer",
      "postes-circle-layer",
      "postes-layer",
      "ucs-circle-layer",
      "ucs-layer",
      "uc-curitiba-circle-layer",
      "capacitores-circle-layer",
      "capacitores-layer",
      "lines-layer",
    ];

    final targetLayers = <String>[];
    if (mapsState.showSubestations) {
      targetLayers.addAll(["subestacoes-circle-layer", "subestacoes-layer"]);
    }
    if (mapsState.showChaves) {
      targetLayers.addAll(["chaves-circle-layer", "chaves-layer"]);
    }
    if (mapsState.showTransformadores) {
      targetLayers.addAll(["transformadores-circle-layer", "transformadores-layer"]);
    }
    if (mapsState.showPostes) {
      targetLayers.addAll(["postes-circle-layer", "postes-layer"]);
    }
    if (mapsState.showCapacitors) {
      targetLayers.addAll(["capacitores-circle-layer", "capacitores-layer"]);
    }
    if (mapsState.showUcCuritibaLayer) {
      targetLayers.addAll(["ucs-circle-layer", "ucs-layer", "uc-curitiba-circle-layer"]);
    }
    if (mapsState.loadActiveRoads) {
      targetLayers.add("lines-layer");
    }

    final queryLayers = (targetLayers.isNotEmpty ? targetLayers : validExistingLayers)
        .where(validExistingLayers.contains)
        .toList();

    final double logicalSize = 6.0;
    final logicalRect = Rect.fromLTRB(
      point.x - logicalSize,
      point.y - logicalSize,
      point.x + logicalSize,
      point.y + logicalSize,
    );

    // 1. FAST PHASE: Instant MapLibre GL GPU vector tile query (< 5ms)
    final mapResults = await Future.wait<List<dynamic>>([
      mapController
          .queryRenderedFeaturesInRect(logicalRect, queryLayers, null)
          .catchError((e) {
        debugPrint("[MapFeaturePicker] Error logical query: $e");
        return <dynamic>[];
      }),
      mapController
          .queryRenderedFeaturesInRect(logicalRect, const <String>[], null)
          .catchError((e) {
        debugPrint("[MapFeaturePicker] Error all-layers logical query: $e");
        return <dynamic>[];
      }),
      mapController
          .queryRenderedFeatures(point, const <String>[], null)
          .catchError((e) {
        debugPrint("[MapFeaturePicker] Error point query: $e");
        return <dynamic>[];
      }),
    ]);

    final List<dynamic> vectorFeatures = [];
    for (final res in mapResults) {
      if (res is List) {
        vectorFeatures.addAll(res);
      }
    }

    final Map<String, Map<String, dynamic>> uniqueMap = {};
    int featureCounter = 0;
    for (final f in vectorFeatures) {
      Map<String, dynamic>? fMap;
      if (f is Map) {
        fMap = Map<String, dynamic>.from(f);
      } else if (f is String) {
        try {
          fMap = Map<String, dynamic>.from(jsonDecode(f) as Map);
        } catch (_) {}
      }

      if (fMap != null) {
        final layerId = detectLayer(fMap);
        if (layerId.isEmpty) continue;
        final props = fMap['properties'];
        String? id;
        if (props is Map) {
          final propsMap = Map<String, dynamic>.from(props);
          final rawId = _getPropVal(propsMap, [
            'id',
            'cod',
            'cod_local',
            'num_equip',
            'transformador',
            'trafo',
            'chave',
            'alimentador',
            'poste',
            'isn_uc',
            'uc',
          ]);
          if (rawId.isNotEmpty) {
            id = rawId;
          }
        }
        id ??= 'feat_${featureCounter++}_${fMap.hashCode}';
        final key = '${layerId}_${id}_${fMap.hashCode}';
        uniqueMap[key] = fMap;
      }
    }
    final features = uniqueMap.values.toList();

    final List<TransformadorModel> transformadores = [];
    final List<ChaveModel> chaves = [];
    final List<SubestacaoModel> subestacoes = [];
    final List<Map<String, dynamic>> capacitores = [];
    final List<AlimentadorModel> postes = [];
    final List<UcCuritibaModel> ucs = [];

    final Set<String> processedKeys = {};

    final alimentadorRepo = ref.read(alimentadorRepositoryProvider);
    final transformadorRepo = ref.read(transformadorRepositoryProvider);
    final chavesRepo = ref.read(chavesRepositoryProvider);
    final ucRepo = ref.read(ucCuritibaRepositoryProvider);

    double? targetLat;
    double? targetLng;

    for (final fMap in features) {
      final lId = detectLayer(fMap);
      if (lId.isEmpty) continue;

      double? featLat;
      double? featLng;
      final geom = fMap['geometry'];
      if (geom is Map) {
        final coords = geom['coordinates'];
        if (coords is List && coords.length >= 2) {
          final c0 = coords[0];
          final c1 = coords[1];
          if (c0 is num && c1 is num) {
            featLng = c0.toDouble();
            featLat = c1.toDouble();
          }
        }
      }

      final rawProps = fMap['properties'];
      final props =
          rawProps is Map ? Map<String, dynamic>.from(rawProps) : <String, dynamic>{};
      final id = _getPropVal(props, ['id', 'transformador', 'trafo', 'chave', 'alimentador', 'poste', 'subestacao', 'isn_uc']);
      final cod = _getPropVal(props, ['cod', 'cod_local', 'num_equip', 'numero']);

      final key = '$lId-${id.isNotEmpty ? id : cod}';
      if (key != '$lId-' && processedKeys.contains(key)) continue;
      if (key != '$lId-') processedKeys.add(key);

      if (lId == 'transformadores-layer') {
        TransformadorModel? realModel;
        if (cod.isNotEmpty) realModel = await transformadorRepo.searchTransformador(cod);
        if (realModel == null && id.isNotEmpty) realModel = await transformadorRepo.searchTransformador(id);
        realModel ??= TransformadorModel(
          id: id.isNotEmpty ? id : (cod.isNotEmpty ? cod : 'TRAFO'),
          cod: cod.isNotEmpty ? cod : (id.isNotEmpty ? id : ''),
          nome: props['nome']?.toString() ?? props['tipo_ponto']?.toString() ?? 'Transformador',
          transformador: props['transformador']?.toString() ?? (cod.isNotEmpty ? cod : id),
          tensaoParam: props['tensao_param']?.toString() ?? '',
          especificacao: props['especificacao']?.toString() ?? '',
          latitude: featLat ?? latLng.latitude,
          longitude: featLng ?? latLng.longitude,
          tagsJson: props['tags_json']?.toString() ?? '{}',
        );
        if (!transformadores.any((item) => item.id == realModel!.id || (realModel.cod.isNotEmpty && item.cod == realModel.cod))) {
          transformadores.add(realModel);
          targetLat ??= realModel.latitude;
          targetLng ??= realModel.longitude;
        }
      } else if (lId == 'chaves-layer') {
        ChaveModel? realModel;
        if (cod.isNotEmpty) realModel = await chavesRepo.searchChave(cod);
        if (realModel == null && id.isNotEmpty) realModel = await chavesRepo.searchChave(id);
        realModel ??= ChaveModel(
          id: id.isNotEmpty ? id : (cod.isNotEmpty ? cod : 'CHAVE'),
          cod: cod.isNotEmpty ? cod : (id.isNotEmpty ? id : ''),
          nome: props['nome']?.toString() ?? props['tipo_ponto']?.toString() ?? 'Chave',
          chave: props['chave']?.toString() ?? (cod.isNotEmpty ? cod : id),
          latitude: featLat ?? latLng.latitude,
          longitude: featLng ?? latLng.longitude,
          tagsJson: props['tags_json']?.toString() ?? '{}',
        );
        if (!chaves.any((item) => item.id == realModel!.id || (realModel.cod.isNotEmpty && item.cod == realModel.cod))) {
          chaves.add(realModel);
          targetLat ??= realModel.latitude;
          targetLng ??= realModel.longitude;
        }
      } else if (lId == 'subestacoes-layer') {
        SubestacaoModel sModel = SubestacaoModel(
          id: id.isNotEmpty ? id : cod,
          nome: props['nome']?.toString() ?? 'Subestação',
          operador: props['operador']?.toString() ?? '',
          tensao: props['tensao']?.toString() ?? '',
          latitude: featLat ?? latLng.latitude,
          longitude: featLng ?? latLng.longitude,
        );
        final cached = mapsState.subestacoes.firstWhere(
          (item) => sModel.id.isNotEmpty && item.id == sModel.id,
          orElse: () => sModel,
        );
        if (!subestacoes.any((item) => item.id == cached.id)) {
          subestacoes.add(cached);
          targetLat ??= cached.latitude;
          targetLng ??= cached.longitude;
        }
      } else if (lId == 'capacitores-layer') {
        capacitores.add(props);
        targetLat ??= featLat ?? latLng.latitude;
        targetLng ??= featLng ?? latLng.longitude;
      } else if (lId == 'postes-layer') {
        AlimentadorModel? realModel;
        if (cod.isNotEmpty) realModel = await alimentadorRepo.searchAlimentador(cod);
        if (realModel == null && id.isNotEmpty) realModel = await alimentadorRepo.searchAlimentador(id);
        realModel ??= AlimentadorModel(
          id: id.isNotEmpty ? id : (cod.isNotEmpty ? cod : 'POSTE'),
          cod: cod.isNotEmpty ? cod : (id.isNotEmpty ? id : ''),
          nomeAlimentador: props['nome_alimentador']?.toString() ?? props['alimentador']?.toString() ?? '',
          tipoPonto: props['tipo_ponto']?.toString() ?? 'Poste',
          paramPhone: props['param_phone']?.toString() ?? '',
          latitude: featLat ?? latLng.latitude,
          longitude: featLng ?? latLng.longitude,
          tagsJson: props['tags_json']?.toString() ?? '{}',
        );
        if (!postes.any((item) => item.id == realModel!.id || (realModel.cod.isNotEmpty && item.cod == realModel.cod))) {
          postes.add(realModel);
          targetLat ??= realModel.latitude;
          targetLng ??= realModel.longitude;
        }
      } else if (lId == 'ucs-layer' || lId == 'uc-curitiba-layer') {
        final isnUcVal = _getPropVal(props, ['isn_uc', 'uc', 'id']);
        final uModel = UcCuritibaModel(
          isnUc: isnUcVal.isNotEmpty ? isnUcVal : id,
          codLocal: props['cod_local_uc']?.toString() ?? props['cod_local']?.toString(),
          regional: props['regional']?.toString(),
          tipo: props['tipo']?.toString(),
          latitude: featLat ?? latLng.latitude,
          longitude: featLng ?? latLng.longitude,
        );
        if (!ucs.any((item) => item.isnUc == uModel.isnUc)) {
          ucs.add(uModel);
          targetLat ??= uModel.latitude;
          targetLng ??= uModel.longitude;
        }
      }
    }

    final bool hasFoundAssets = transformadores.isNotEmpty ||
        chaves.isNotEmpty ||
        subestacoes.isNotEmpty ||
        capacitores.isNotEmpty ||
        postes.isNotEmpty ||
        ucs.isNotEmpty;

    if (hasFoundAssets) {
      List<UcCuritibaModel> finalUcs = ucs;
      if (finalUcs.isEmpty && mapsState.showUcCuritibaLayer) {
        try {
          final double qLat = targetLat ?? latLng.latitude;
          final double qLng = targetLng ?? latLng.longitude;
          finalUcs = await ucRepo
              .getUcsAtCoordinate(qLat, qLng, delta: 0.00003)
              .timeout(
                const Duration(milliseconds: 500),
                onTimeout: () => <UcCuritibaModel>[],
              );
        } catch (_) {}
      }

      return GroupedAssetsAtLocation(
        postes: postes,
        transformadores: transformadores,
        chaves: chaves,
        subestacoes: subestacoes,
        capacitores: capacitores,
        ucs: finalUcs,
      );
    }

    // Se nenhum ativo foi tocado, encerra sem abrir modal
    return GroupedAssetsAtLocation();
  }

  static String detectLayer(Map<String, dynamic> f) {
    final layer = f['layer'] ?? f['layerId'] ?? f['layer_id'];
    String rawId = '';
    if (layer is Map) {
      rawId = (layer['id']?.toString() ?? '').toLowerCase();
    } else if (layer is String) {
      rawId = layer.toLowerCase();
    }

    if (rawId.contains('transf') || rawId.contains('trafo')) return 'transformadores-layer';
    if (rawId.contains('chave')) return 'chaves-layer';
    if (rawId.contains('subestac') || rawId.contains('subesta') || rawId == 'se') return 'subestacoes-layer';
    if (rawId.contains('capacit') || rawId.contains('banco')) return 'capacitores-layer';
    if (rawId.contains('poste') || rawId.contains('alim') || rawId.contains('outro')) return 'postes-layer';
    if (rawId.contains('uc') || rawId.contains('unid') || rawId.contains('consum')) return 'ucs-layer';

    final srcLayer =
        (f['sourceLayer'] ?? f['source-layer'] ?? f['source_layer'] ?? f['source'])?.toString().toLowerCase();
    if (srcLayer != null && srcLayer.isNotEmpty) {
      if (srcLayer.contains('transf') || srcLayer.contains('trafo')) return 'transformadores-layer';
      if (srcLayer.contains('chave')) return 'chaves-layer';
      if (srcLayer.contains('subestac') || srcLayer.contains('subesta') || srcLayer == 'se') return 'subestacoes-layer';
      if (srcLayer.contains('capacit') || srcLayer.contains('banco')) return 'capacitores-layer';
      if (srcLayer.contains('poste') || srcLayer.contains('alim') || srcLayer.contains('outro')) return 'postes-layer';
      if (srcLayer.contains('uc') || srcLayer.contains('unid') || srcLayer.contains('consum')) return 'ucs-layer';
      if (srcLayer.contains('line') || srcLayer.contains('linha')) return 'lines-layer';
    }

    final props = f['properties'];
    if (props is Map) {
      final propsMap = Map<String, dynamic>.from(props);
      final keys = propsMap.keys.map((k) => k.toString().toLowerCase()).toSet();
      final vals = propsMap.values.map((v) => v.toString().toLowerCase()).toList();

      final t = (props['type'] ?? props['tipo_ponto'] ?? props['layer'] ?? props['tipo'] ?? props['nome'])
          ?.toString()
          .toLowerCase();
      if (t != null) {
        if (t.contains('transf') || t.contains('trafo')) {
          return 'transformadores-layer';
        }
        if (t.contains('chave')) return 'chaves-layer';
        if (t.contains('subestac') || t.contains('subesta')) return 'subestacoes-layer';
        if (t.contains('capacit') || t.contains('banco')) return 'capacitores-layer';
        if (t.contains('poste') || t.contains('alim') || t.contains('outro')) return 'postes-layer';
        if (t.contains('uc') || t.contains('unid') || t.contains('consum')) return 'ucs-layer';
      }

      if (propsMap['transformador'] != null ||
          propsMap['tensao_param'] != null ||
          propsMap['especificacao'] != null ||
          keys.any((k) => k.contains('transf') || k.contains('trafo')) ||
          vals.any((v) => v.contains('transf') || v.contains('trafo'))) {
        return 'transformadores-layer';
      }
      if (propsMap['chave'] != null ||
          keys.any((k) => k.contains('chave')) ||
          vals.any((v) => v.contains('chave'))) {
        return 'chaves-layer';
      }
      if (propsMap['isn_uc'] != null ||
          propsMap['uc'] != null ||
          propsMap['cod_local_uc'] != null ||
          keys.any((k) => k.contains('isn_uc') || k == 'uc' || k.contains('consum'))) {
        return 'ucs-layer';
      }
      if (propsMap['subestacao'] != null ||
          keys.any((k) => k.contains('subestac') || k.contains('subesta'))) {
        return 'subestacoes-layer';
      }
      if (propsMap['capacitor'] != null ||
          keys.any((k) => k.contains('capacit') || k.contains('banco'))) {
        return 'capacitores-layer';
      }
      if (propsMap['poste'] != null ||
          propsMap['nome_alimentador'] != null ||
          propsMap['alimentador'] != null ||
          keys.any((k) => k.contains('poste') || k.contains('alim') || k.contains('outro'))) {
        return 'postes-layer';
      }
    }
    return '';
  }
}
