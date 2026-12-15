import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:fieldgrid_mobile/core/database/mbtiles_service_database.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/maps_viewmodel.dart';

class MapMarkerLayerOverlay extends ConsumerStatefulWidget {
  final MapLibreMapController? controller;
  final bool isStyleLoaded;

  const MapMarkerLayerOverlay({
    super.key,
    required this.controller,
    required this.isStyleLoaded,
  });

  @override
  ConsumerState<MapMarkerLayerOverlay> createState() => _MapMarkerLayerOverlayState();
}

class _MapMarkerLayerOverlayState extends ConsumerState<MapMarkerLayerOverlay> {
  bool _initialized = false;
  bool _usesMbtiles = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null && widget.isStyleLoaded) {
      _setupSourcesAndLayers();
    }
  }

  @override
  void didUpdateWidget(covariant MapMarkerLayerOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.controller != null && widget.isStyleLoaded) {
      if (oldWidget.controller != widget.controller || oldWidget.isStyleLoaded != widget.isStyleLoaded) {
        _initialized = false;
      }
      if (!_initialized) {
        _setupSourcesAndLayers();
      }
    }
  }

  Future<void> _safeAddSource(MapLibreMapController controller, String sourceId, Map<String, dynamic> data) async {
    try {
      await controller.addSource(sourceId, GeojsonSourceProperties(data: data));
    } catch (e) {
      try {
        await controller.setGeoJsonSource(sourceId, data);
      } catch (_) {}
    }
  }

  Future<void> _safeAddCircleLayer(
    MapLibreMapController controller,
    String sourceId,
    String layerId,
    CircleLayerProperties properties, {
    double? minzoom,
    double? maxzoom,
    String? sourceLayer,
  }) async {
    try {
      await controller.addCircleLayer(
        sourceId,
        layerId,
        properties,
        minzoom: minzoom,
        maxzoom: maxzoom,
        sourceLayer: sourceLayer,
      );
    } catch (e) {
      debugPrint("[MapMarkerLayerOverlay] Erro ao adicionar CircleLayer $layerId: $e");
    }
  }

  Future<void> _safeAddSymbolLayer(
    MapLibreMapController controller,
    String sourceId,
    String layerId,
    SymbolLayerProperties properties, {
    double? minzoom,
    double? maxzoom,
    String? sourceLayer,
  }) async {
    try {
      await controller.addSymbolLayer(
        sourceId,
        layerId,
        properties,
        minzoom: minzoom,
        maxzoom: maxzoom,
        sourceLayer: sourceLayer,
      );
    } catch (e) {
      debugPrint("[MapMarkerLayerOverlay] Erro ao adicionar SymbolLayer $layerId: $e");
    }
  }

  Future<void> _safeAddLineLayer(
    MapLibreMapController controller,
    String sourceId,
    String layerId,
    LineLayerProperties properties, {
    double? minzoom,
    double? maxzoom,
    String? sourceLayer,
  }) async {
    try {
      await controller.addLineLayer(
        sourceId,
        layerId,
        properties,
        minzoom: minzoom,
        maxzoom: maxzoom,
        sourceLayer: sourceLayer,
      );
    } catch (e) {
      debugPrint("[MapMarkerLayerOverlay] Erro ao adicionar LineLayer $layerId: $e");
    }
  }

  Future<void> _registerIconImages(MapLibreMapController controller) async {
    final iconsToRegister = {
      'icon-subestacao': (GeofieldAssetColors.subestacao, 'subestacao'),
      'icon-chave': (GeofieldAssetColors.chave, 'chave'),
      'icon-transformador': (GeofieldAssetColors.transformador, 'transformador'),
      'icon-poste': (GeofieldAssetColors.poste, 'poste'),
      'icon-capacitores': (GeofieldAssetColors.capacitor, 'capacitores'),
      'icon-search-highlight': (GeofieldAssetColors.chave, 'highlight'),
      'icon-pin-origin': (const Color(0xFF10B981), 'pin-origin'),
      'icon-field-truck': (const Color(0xFF0284C7), 'field-truck'),
      'icon-field-truck': (const Color(0xFF0284C7), 'field-truck'),
      'icon-pin-destination': (GeofieldAssetColors.chave, 'pin-destination'),
      'icon-pin-waypoint': (const Color(0xFF0284C7), 'pin-waypoint'),
      'icon-polyline-arrow': (Colors.white, 'polyline-arrow'),
    };

    for (final entry in iconsToRegister.entries) {
      try {
        final bytes = await GeofieldMapIconGenerator.getIconBytes(
          color: entry.value.$1,
          type: entry.value.$2,
        );
        await controller.addImage(entry.key, bytes);
        debugPrint('[MapMarkerLayerOverlay] Ícone vetorial Canvas ${entry.key} registrado no MapLibre (${bytes.length} bytes)');
      } catch (e) {
        debugPrint('[MapMarkerLayerOverlay] Erro ao registrar ícone ${entry.key}: $e');
      }
    }
  }

  Future<void> _setupSourcesAndLayers() async {
    final controller = widget.controller;
    if (controller == null || !widget.isStyleLoaded || _initialized) return;

    _initialized = true;
    final state = ref.read(mapsViewModelProvider);

    try {
      // 1. Tentar carregar a fonte nativa de Vector Tiles (.mbtiles)
      final mbtilesPath = await ref.read(mbtilesDatabaseProvider).getMbtilesFilePath();
      if (mbtilesPath != null) {
        try {
          await controller.addSource(
            "geofield-mbtiles-source",
            VectorSourceProperties(
              url: "mbtiles://$mbtilesPath",
              minzoom: 10,
              maxzoom: 15, // Capped a 15 para o MapLibre GL reescalar os tiles automaticamente até zoom 22
            ),
          );
          _usesMbtiles = true;
          debugPrint("[MapMarkerLayerOverlay] Fonte de dados vetoriais MBTiles configurada com sucesso.");
        } catch (e) {
          debugPrint("[MapMarkerLayerOverlay] Erro ao adicionar fonte MBTiles ($e). Ativando fallback GeoJSON.");
          _usesMbtiles = false;
        }
      }

      // 2. Registrar fontes GeoJSON dinâmicas como fallback se MBTiles não estiver disponível
      if (!_usesMbtiles) {
        await _safeAddSource(controller, "subestacoes-source", state.subestacoesGeoJson);
        await _safeAddSource(controller, "chaves-source", state.chavesGeoJson);
        await _safeAddSource(controller, "transformadores-source", state.transformadoresGeoJson);
        await _safeAddSource(controller, "postes-source", state.postesGeoJson);
        await _safeAddSource(controller, "capacitores-source", state.capacitoresGeoJson);
        await _safeAddSource(controller, "lines-source", state.polylinesGeoJson);
      }

      // Fonte da camada de UC Curitiba
      await _safeAddSource(controller, "uc-curitiba-source", state.ucCuritibaGeoJson);

      // 3. Registrar imagens vetoriais no atlas de texturas do MapLibre GL
      await _registerIconImages(controller);

      final hideAssetLayers = state.isNavigating || state.currentRouteDetails != null;

      // 4. Subestações (SE) — Circle Layer de toque (Invisível) + Symbol Layer
      await _safeAddCircleLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "subestacoes-source",
        "subestacoes-circle-layer",
        CircleLayerProperties(
          visibility: (!hideAssetLayers && state.showSubestations) ? "visible" : "none",
          circleRadius: 16.0,
          circleOpacity: 0.01,
          circleStrokeWidth: 0.0,
        ),
        sourceLayer: _usesMbtiles ? "subestacoes" : null,
      );
      await _safeAddSymbolLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "subestacoes-source",
        "subestacoes-layer",
        SymbolLayerProperties(
          visibility: (!hideAssetLayers && state.showSubestations) ? "visible" : "none",
          iconImage: "icon-subestacao",
          iconSize: 0.75,
          iconAnchor: "center",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
        sourceLayer: _usesMbtiles ? "subestacoes" : null,
      );

      // 5. Chaves (C) — Circle Layer de toque (Invisível) + Symbol Layer (minzoom: 13.5)
      await _safeAddCircleLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "chaves-source",
        "chaves-circle-layer",
        CircleLayerProperties(
          visibility: (!hideAssetLayers && state.showChaves) ? "visible" : "none",
          circleRadius: 10.0,
          circleOpacity: 0.01,
          circleStrokeWidth: 0.0,
        ),
        minzoom: 13.5,
        sourceLayer: _usesMbtiles ? "chaves" : null,
      );
      await _safeAddSymbolLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "chaves-source",
        "chaves-layer",
        SymbolLayerProperties(
          visibility: (!hideAssetLayers && state.showChaves) ? "visible" : "none",
          iconImage: "icon-chave",
          iconSize: 0.70,
          iconAnchor: "center",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
        minzoom: 13.5,
        sourceLayer: _usesMbtiles ? "chaves" : null,
      );

      // 6. Transformadores (T) — Circle Layer de toque (Invisível) + Symbol Layer (minzoom: 14.0)
      await _safeAddCircleLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "transformadores-source",
        "transformadores-circle-layer",
        CircleLayerProperties(
          visibility: (!hideAssetLayers && state.showTransformadores) ? "visible" : "none",
          circleRadius: 10.0,
          circleOpacity: 0.01,
          circleStrokeWidth: 0.0,
        ),
        minzoom: 14.0,
        sourceLayer: _usesMbtiles ? "transformadores" : null,
      );
      await _safeAddSymbolLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "transformadores-source",
        "transformadores-layer",
        SymbolLayerProperties(
          visibility: (!hideAssetLayers && state.showTransformadores) ? "visible" : "none",
          iconImage: "icon-transformador",
          iconSize: 0.70,
          iconAnchor: "center",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
        minzoom: 14.0,
        sourceLayer: _usesMbtiles ? "transformadores" : null,
      );

      // 7. Postes (P) — Circle Layer de toque (Invisível) + Symbol Layer (minzoom: 15.0 - Nível de Quadras)
      await _safeAddCircleLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "postes-source",
        "postes-circle-layer",
        CircleLayerProperties(
          visibility: (!hideAssetLayers && state.showPostes) ? "visible" : "none",
          circleRadius: 8.0,
          circleOpacity: 0.01,
          circleStrokeWidth: 0.0,
        ),
        minzoom: 15.0,
        sourceLayer: _usesMbtiles ? "postes" : null,
      );
      await _safeAddSymbolLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "postes-source",
        "postes-layer",
        SymbolLayerProperties(
          visibility: (!hideAssetLayers && state.showPostes) ? "visible" : "none",
          iconImage: "icon-poste",
          iconSize: 0.65,
          iconAnchor: "center",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
        minzoom: 15.0,
        sourceLayer: _usesMbtiles ? "postes" : null,
      );

      // 7b. Unidades Consumidoras (UC Curitiba) — Circle Layer (minzoom: 15.0)
      await _safeAddCircleLayer(
        controller,
        "uc-curitiba-source",
        "uc-curitiba-circle-layer",
        CircleLayerProperties(
          visibility: (!hideAssetLayers && state.showUcCuritibaLayer) ? "visible" : "none",
          circleRadius: 10.0,
          circleColor: "#8B5CF6",
          circleOpacity: 0.75,
          circleStrokeWidth: 1.5,
          circleStrokeColor: "#FFFFFF",
        ),
        minzoom: 15.0,
      );

      // 8. Capacitores — Circle Layer de toque (Invisível) + Symbol Layer (minzoom: 10.0)
      await _safeAddCircleLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "capacitores-source",
        "capacitores-circle-layer",
        CircleLayerProperties(
          visibility: (!hideAssetLayers && state.showCapacitors) ? "visible" : "none",
          circleRadius: 14.0,
          circleOpacity: 0.01,
          circleStrokeWidth: 0.0,
        ),
        minzoom: 10.0,
        sourceLayer: _usesMbtiles ? "linhas" : null,
      );
      await _safeAddSymbolLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "capacitores-source",
        "capacitores-layer",
        SymbolLayerProperties(
          visibility: (!hideAssetLayers && state.showCapacitors) ? "visible" : "none",
          iconImage: "icon-capacitores",
          iconSize: 0.70,
          iconAnchor: "center",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
        minzoom: 10.0,
        sourceLayer: _usesMbtiles ? "linhas" : null,
      );

      // 9. Camada das Linhas de Alimentadores (Rede Elétrica)
      await _safeAddLineLayer(
        controller,
        _usesMbtiles ? "geofield-mbtiles-source" : "lines-source",
        "lines-layer",
        LineLayerProperties(
          visibility: (!hideAssetLayers && state.loadActiveRoads) ? "visible" : "none",
          lineColor: GeofieldAssetColors.linhaHex,
          lineWidth: 2.5,
          lineOpacity: 0.85,
        ),
        sourceLayer: _usesMbtiles ? "linhas" : null,
      );

      // 10. Camada de Rota de Navegação (OSRM - Renderizada sob os marcadores para que as pins fiquem no meio/sobre a rota)
      await _safeAddSource(controller, "route-source", state.polylinesGeoJson);
      await _safeAddLineLayer(
        controller,
        "route-source",
        "route-layer",
        const LineLayerProperties(
          lineColor: "#0284C7",
          lineWidth: 6.0,
          lineOpacity: 0.9,
          lineJoin: "round",
          lineCap: "round",
        ),
      );

      // 10b. Marcador Destaque de Pesquisa / Seleção no Mapa (Pin Vermelho estilo Alfinete Ampliado)
      await _safeAddSource(controller, "search-highlight-source", state.searchHighlightGeoJson);
      await _safeAddSymbolLayer(
        controller,
        "search-highlight-source",
        "search-highlight-layer",
        const SymbolLayerProperties(
          iconImage: "icon-pin-destination",
          iconSize: 1.20,
          iconAnchor: "bottom",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
      );

      // 10c. Marcador de Origem da Rota (Pin Verde visível apenas na previsão de rota)
      await _safeAddSource(controller, "origin-highlight-source", state.originHighlightGeoJson);
      await _safeAddSymbolLayer(
        controller,
        "origin-highlight-source",
        "origin-highlight-layer",
        SymbolLayerProperties(
          visibility: (!state.isNavigating && state.currentRouteDetails != null) ? "visible" : "none",
          iconImage: "icon-pin-origin",
          iconSize: 1.0,
          iconAnchor: "bottom",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
      );

      // 10e. Camada Própria do Carro de Navegação (Caminhonete Operacional - Visível APENAS durante navegação)
      await _safeAddSource(controller, "car-source", state.carGeoJson);
      await _safeAddSymbolLayer(
        controller,
        "car-source",
        "car-layer",
        SymbolLayerProperties(
          visibility: state.isNavigating ? "visible" : "none",
          iconImage: "icon-field-truck",
          iconSize: 1.15,
          iconAnchor: "center",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
          iconRotate: const ["get", "bearing"],
          iconRotationAlignment: "map",
          iconPitchAlignment: "map",
        ),
      );

      // 10d. Marcadores de Waypoints e Rota (Origem: Verde, Destino: Vermelho, Intermediários: Laranja)
      await _safeAddSource(controller, "route-waypoints-source", state.routeWaypointsGeoJson);
      await _safeAddSymbolLayer(
        controller,
        "route-waypoints-source",
        "route-waypoints-layer",
        const SymbolLayerProperties(
          iconImage: ["get", "icon"],
          iconSize: 0.90,
          iconAnchor: "bottom",
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
        ),
      );

      // 10a. Setas de Direção Nativas ao longo da Polilinha da Rota
      await _safeAddSymbolLayer(
        controller,
        "route-source",
        "route-arrows-layer",
        const SymbolLayerProperties(
          iconImage: "icon-polyline-arrow",
          symbolPlacement: "line",
          symbolSpacing: 120.0,
          iconSize: 1.30,
          iconAllowOverlap: true,
          iconIgnorePlacement: true,
          iconKeepUpright: false,
        ),
      );

      await _syncSourcesAndVisibility(null, state);
    } catch (e) {
      debugPrint("[MapMarkerLayerOverlay] Erro ao configurar camadas MapLibre: $e");
    }
  }

  Future<void> _syncSourcesAndVisibility(MapsState? previous, MapsState next) async {
    final controller = widget.controller;
    if (controller == null || !_initialized) return;

    try {
      if (!_usesMbtiles) {
        if (next.showSubestations && (previous == null || previous.subestacoes != next.subestacoes || !previous.showSubestations)) {
          try { await controller.setGeoJsonSource("subestacoes-source", next.subestacoesGeoJson); } catch (_) {}
        }
        if (next.showChaves && (previous == null || previous.chaves != next.chaves || !previous.showChaves)) {
          try { await controller.setGeoJsonSource("chaves-source", next.chavesGeoJson); } catch (_) {}
        }
        if (next.showTransformadores && (previous == null || previous.transformadores != next.transformadores || !previous.showTransformadores)) {
          try { await controller.setGeoJsonSource("transformadores-source", next.transformadoresGeoJson); } catch (_) {}
        }
        if (next.showPostes && (previous == null || previous.postes != next.postes || !previous.showPostes)) {
          try { await controller.setGeoJsonSource("postes-source", next.postesGeoJson); } catch (_) {}
        }
        if (next.showUcCuritibaLayer && next.ucCuritibaPoints.isNotEmpty) {
          if (previous == null || previous.ucCuritibaPoints != next.ucCuritibaPoints || previous.showUcCuritibaLayer != next.showUcCuritibaLayer) {
            try { await controller.setGeoJsonSource("uc-curitiba-source", next.ucCuritibaGeoJson); } catch (_) {}
          }
        } else if (previous == null || previous.showUcCuritibaLayer != next.showUcCuritibaLayer || previous.ucCuritibaPoints.isNotEmpty) {
          try { await controller.setGeoJsonSource("uc-curitiba-source", const {"type": "FeatureCollection", "features": []}); } catch (_) {}
        }
        if (next.showCapacitors && (previous == null || previous.capacitorPoints != next.capacitorPoints || !previous.showCapacitors)) {
          try { await controller.setGeoJsonSource("capacitores-source", next.capacitoresGeoJson); } catch (_) {}
        }
        if (next.loadActiveRoads && (previous == null || previous.polylines != next.polylines || !previous.loadActiveRoads)) {
          try { await controller.setGeoJsonSource("lines-source", next.polylinesGeoJson); } catch (_) {}
        }
      }

      if (previous == null || previous.polylines != next.polylines) {
        try {
          await controller.setGeoJsonSource("route-source", next.polylinesGeoJson);
          debugPrint("[MapMarkerLayerOverlay] route-source atualizado no MapLibre GL com ${next.polylines.length} polilinhas.");
        } catch (e) {
          debugPrint("[MapMarkerLayerOverlay] Erro ao atualizar route-source: $e");
        }
      }

      if (previous == null || previous.searchedLocation != next.searchedLocation) {
        try {
          await controller.setGeoJsonSource("search-highlight-source", next.searchHighlightGeoJson);
          if (next.searchedLocation != null) {
            await controller.setLayerProperties(
              "search-highlight-layer",
              const SymbolLayerProperties(
                iconSize: 1.20,
                iconAnchor: "bottom",
                iconAllowOverlap: true,
                iconIgnorePlacement: true,
              ),
            );
          }
          debugPrint("[MapMarkerLayerOverlay] search-highlight-source atualizado com tamanho em destaque no MapLibre GL em ${next.searchedLocation}.");
        } catch (e) {
          debugPrint("[MapMarkerLayerOverlay] Erro ao atualizar search-highlight-source: $e");
        }
      }

      if (previous == null || previous.originHighlightGeoJson != next.originHighlightGeoJson) {
        try {
          await controller.setGeoJsonSource("origin-highlight-source", next.originHighlightGeoJson);
          debugPrint("[MapMarkerLayerOverlay] origin-highlight-source atualizado no MapLibre GL.");
        } catch (e) {
          debugPrint("[MapMarkerLayerOverlay] Erro ao atualizar origin-highlight-source: $e");
        }
      }

      if (previous == null ||
          previous.carGeoJson != next.carGeoJson ||
          previous.isNavigating != next.isNavigating) {
        try {
          await controller.setGeoJsonSource("car-source", next.carGeoJson);
          debugPrint("[MapMarkerLayerOverlay] car-source atualizado no MapLibre GL.");
        } catch (e) {
          debugPrint("[MapMarkerLayerOverlay] Erro ao atualizar car-source: $e");
        }
      }

      if (previous == null ||
          previous.isNavigating != next.isNavigating ||
          previous.currentRouteDetails != next.currentRouteDetails) {
        final carVis = next.isNavigating ? "visible" : "none";
        final originVis = (!next.isNavigating && next.currentRouteDetails != null) ? "visible" : "none";
        try {
          await controller.setLayerVisibility("car-layer", next.isNavigating);
          await controller.setLayerProperties(
            "car-layer",
            SymbolLayerProperties(
              visibility: carVis,
              iconImage: "icon-field-truck",
              iconSize: 1.15,
              iconAnchor: "center",
              iconAllowOverlap: true,
              iconIgnorePlacement: true,
              iconRotate: const ["get", "bearing"],
              iconRotationAlignment: "map",
              iconPitchAlignment: "map",
            ),
          );
          await controller.setLayerVisibility("origin-highlight-layer", originVis == "visible");
          await controller.setLayerProperties(
            "origin-highlight-layer",
            SymbolLayerProperties(
              visibility: originVis,
              iconImage: "icon-pin-origin",
              iconSize: 1.0,
              iconAnchor: "bottom",
              iconAllowOverlap: true,
              iconIgnorePlacement: true,
            ),
          );
          debugPrint("[MapMarkerLayerOverlay] Visibilidade car-layer: $carVis, origin: $originVis");
        } catch (e) {
          debugPrint("[MapMarkerLayerOverlay] Erro ao alternar visibilidade car-layer/origin: $e");
        }
      }

      if (previous == null || previous.routeWaypointsGeoJson != next.routeWaypointsGeoJson) {
        try {
          await controller.setGeoJsonSource("route-waypoints-source", next.routeWaypointsGeoJson);
          debugPrint("[MapMarkerLayerOverlay] route-waypoints-source atualizado no MapLibre GL.");
        } catch (e) {
          debugPrint("[MapMarkerLayerOverlay] Erro ao atualizar route-waypoints-source: $e");
        }
      }

      final hideAssetLayers = next.isNavigating || next.currentRouteDetails != null;
      final prevHideAssetLayers = previous != null && (previous.isNavigating || previous.currentRouteDetails != null);
      final routeVisibilityChanged = previous == null || prevHideAssetLayers != hideAssetLayers;

      // Alternar visibilidade das camadas no MapLibre GL
      if (routeVisibilityChanged || previous.showSubestations != next.showSubestations) {
        final vis = (!hideAssetLayers && next.showSubestations) ? "visible" : "none";
        try {
          await controller.setLayerProperties(
            "subestacoes-layer",
            SymbolLayerProperties(
              visibility: vis,
              iconImage: "icon-subestacao",
              iconSize: 0.75,
              iconAnchor: "center",
              iconAllowOverlap: true,
              iconIgnorePlacement: true,
            ),
          );
          await controller.setLayerProperties(
            "subestacoes-circle-layer",
            CircleLayerProperties(
              visibility: vis,
              circleRadius: 22.0,
              circleOpacity: 0.01,
              circleStrokeWidth: 0.0,
            ),
          );
        } catch (_) {}
      }
      if (routeVisibilityChanged || previous.showChaves != next.showChaves) {
        final vis = (!hideAssetLayers && next.showChaves) ? "visible" : "none";
        try {
          await controller.setLayerProperties(
            "chaves-layer",
            SymbolLayerProperties(
              visibility: vis,
              iconImage: "icon-chave",
              iconSize: 0.70,
              iconAnchor: "center",
              iconAllowOverlap: true,
              iconIgnorePlacement: true,
            ),
          );
          await controller.setLayerProperties(
            "chaves-circle-layer",
            CircleLayerProperties(
              visibility: vis,
              circleRadius: 20.0,
              circleOpacity: 0.01,
              circleStrokeWidth: 0.0,
            ),
          );
        } catch (_) {}
      }
      if (routeVisibilityChanged || previous.showTransformadores != next.showTransformadores) {
        final vis = (!hideAssetLayers && next.showTransformadores) ? "visible" : "none";
        try {
          await controller.setLayerProperties(
            "transformadores-layer",
            SymbolLayerProperties(
              visibility: vis,
              iconImage: "icon-transformador",
              iconSize: 0.70,
              iconAnchor: "center",
              iconAllowOverlap: true,
              iconIgnorePlacement: true,
            ),
          );
          await controller.setLayerProperties(
            "transformadores-circle-layer",
            CircleLayerProperties(
              visibility: vis,
              circleRadius: 20.0,
              circleOpacity: 0.01,
              circleStrokeWidth: 0.0,
            ),
          );
        } catch (_) {}
      }
      if (routeVisibilityChanged || previous.showPostes != next.showPostes) {
        final vis = (!hideAssetLayers && next.showPostes) ? "visible" : "none";
        try {
          await controller.setLayerProperties(
            "postes-layer",
            SymbolLayerProperties(
              visibility: vis,
              iconImage: "icon-poste",
              iconSize: 0.65,
              iconAnchor: "center",
              iconAllowOverlap: true,
              iconIgnorePlacement: true,
            ),
          );
          await controller.setLayerProperties(
            "postes-circle-layer",
            CircleLayerProperties(
              visibility: vis,
              circleRadius: 18.0,
              circleOpacity: 0.01,
              circleStrokeWidth: 0.0,
            ),
          );
        } catch (_) {}
      }
      if (routeVisibilityChanged || previous.showCapacitors != next.showCapacitors) {
        final vis = (!hideAssetLayers && next.showCapacitors) ? "visible" : "none";
        try {
          await controller.setLayerProperties(
            "capacitores-layer",
            SymbolLayerProperties(
              visibility: vis,
              iconImage: "icon-capacitores",
              iconSize: 0.70,
              iconAnchor: "center",
              iconAllowOverlap: true,
              iconIgnorePlacement: true,
            ),
          );
          await controller.setLayerProperties(
            "capacitores-circle-layer",
            CircleLayerProperties(
              visibility: vis,
              circleRadius: 20.0,
              circleOpacity: 0.01,
              circleStrokeWidth: 0.0,
            ),
          );
        } catch (_) {}
      }
      if (routeVisibilityChanged || previous.showUcCuritibaLayer != next.showUcCuritibaLayer) {
        final vis = (!hideAssetLayers && next.showUcCuritibaLayer) ? "visible" : "none";
        try {
          await controller.setLayerProperties(
            "uc-curitiba-circle-layer",
            CircleLayerProperties(
              visibility: vis,
              circleRadius: 10.0,
              circleColor: "#8B5CF6",
              circleOpacity: 0.75,
              circleStrokeWidth: 1.5,
              circleStrokeColor: "#FFFFFF",
            ),
          );
        } catch (_) {}
      }
      if (routeVisibilityChanged || previous.loadActiveRoads != next.loadActiveRoads) {
        try {
          await controller.setLayerProperties(
            "lines-layer",
            LineLayerProperties(
              visibility: (!hideAssetLayers && next.loadActiveRoads) ? "visible" : "none",
              lineColor: GeofieldAssetColors.linhaHex,
            ),
          );
        } catch (_) {}
      }
    } catch (e) {
      debugPrint("[MapMarkerLayerOverlay] Erro ao sincronizar camadas MapLibre: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<MapsState>(mapsViewModelProvider, (previous, next) {
      if (_initialized) {
        _syncSourcesAndVisibility(previous, next);
      }
    });

    return const SizedBox.shrink();
  }
}
