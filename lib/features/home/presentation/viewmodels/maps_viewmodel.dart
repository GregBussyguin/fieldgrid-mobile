import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fieldgrid_mobile/features/home/data/models/alimentador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/chave_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/transformador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/subestacao_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/subestacoes_curitiba_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/uc_curitiba_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/datasources/osrm_datasource.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/capacitor_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/datasources/uc_curitiba_datasource.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/alimentador_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/chaves_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/transformador_repository.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/route_details_entity.dart';
import 'package:geolocator/geolocator.dart';



part 'maps_viewmodel.g.dart';

class MapsState {
  final List<SubestacaoModel> subestacoes;
  final List<ChaveModel> chaves;
  final List<TransformadorModel> transformadores;
  final List<AlimentadorModel> postes;
  final List<UcMarkerPoint> ucCuritibaPoints;
  final List<Map<String, dynamic>> capacitorPoints;
  final List<List<LatLng>> polylines;
  final List<List<LatLng>> polygons;
  final List<LatLng> routeWaypoints;
  final LatLng? searchedLocation;
  final LatLng? originLocation;
  final double originHeading;
  final RouteDetailsEntity? currentRouteDetails;
  final bool isNavigating;
  final int currentStepIndex;
  final String? destinationTitle;
  final bool hasArrived;
  final bool isCameraTrackingCar;
  final bool isMockNavigationEnabled;
  final bool isLoading;
  final bool isRoutingLoading;
  final bool loadActiveRoads;
  final bool showCapacitors;
  final bool showUcCuritibaLayer;
  final bool showSubestations;
  final bool showChaves;
  final bool showTransformadores;
  final bool showPostes;

  late final Map<String, dynamic> subestacoesGeoJson;
  late final Map<String, dynamic> chavesGeoJson;
  late final Map<String, dynamic> transformadoresGeoJson;
  late final Map<String, dynamic> postesGeoJson;
  late final Map<String, dynamic> ucCuritibaGeoJson;
  late final Map<String, dynamic> capacitoresGeoJson;
  late final Map<String, dynamic> polylinesGeoJson;
  late final Map<String, dynamic> searchHighlightGeoJson;
  late final Map<String, dynamic> originHighlightGeoJson;
  late final Map<String, dynamic> carGeoJson;
  late final Map<String, dynamic> routeWaypointsGeoJson;

  MapsState({
    this.subestacoes = const [],
    this.chaves = const [],
    this.transformadores = const [],
    this.postes = const [],
    this.ucCuritibaPoints = const [],
    this.capacitorPoints = const [],
    this.polylines = const [],
    this.polygons = const [],
    this.routeWaypoints = const [],
    this.searchedLocation,
    this.originLocation,
    this.originHeading = 0.0,
    this.currentRouteDetails,
    this.isNavigating = false,
    this.currentStepIndex = 0,
    this.destinationTitle,
    this.hasArrived = false,
    this.isCameraTrackingCar = true,
    this.isMockNavigationEnabled = false,
    this.isLoading = false,
    this.isRoutingLoading = false,
    this.loadActiveRoads = false,
    this.showCapacitors = true,
    this.showUcCuritibaLayer = false,
    this.showSubestations = true,
    this.showChaves = true,
    this.showTransformadores = true,
    this.showPostes = true,
  }) {
    subestacoesGeoJson = {
      "type": "FeatureCollection",
      "features": subestacoes.map((sub) => {
        "type": "Feature",
        "geometry": {"type": "Point", "coordinates": [sub.longitude, sub.latitude]},
        "properties": {
          "id": sub.id,
          "type": "subestacao",
          "nome": sub.nome,
          "operador": sub.operador,
          "tensao": sub.tensao,
        },
      }).toList(),
    };

    chavesGeoJson = {
      "type": "FeatureCollection",
      "features": chaves.map((chave) => {
        "type": "Feature",
        "geometry": {"type": "Point", "coordinates": [chave.longitude, chave.latitude]},
        "properties": {
          "id": chave.id,
          "type": "chave",
          "cod": chave.cod,
          "nome": chave.nome,
          "chave": chave.chave,
          "tags_json": chave.tagsJson,
        },
      }).toList(),
    };

    transformadoresGeoJson = {
      "type": "FeatureCollection",
      "features": transformadores.map((t) => {
        "type": "Feature",
        "geometry": {"type": "Point", "coordinates": [t.longitude, t.latitude]},
        "properties": {
          "id": t.id,
          "type": "transformador",
          "cod": t.cod,
          "nome": t.nome,
          "transformador": t.transformador,
          "tensao_param": t.tensaoParam,
          "especificacao": t.especificacao,
          "tags_json": t.tagsJson,
        },
      }).toList(),
    };

    postesGeoJson = {
      "type": "FeatureCollection",
      "features": postes.map((p) => {
        "type": "Feature",
        "geometry": {"type": "Point", "coordinates": [p.longitude, p.latitude]},
        "properties": {
          "id": p.id,
          "type": "poste",
          "cod": p.cod,
          "nome_alim": p.nomeAlimentador,
          "param_phone": p.paramPhone,
          "tipo_ponto": p.tipoPonto,
          "tags_json": p.tagsJson,
        },
      }).toList(),
    };

    ucCuritibaGeoJson = {
      "type": "FeatureCollection",
      "features": ucCuritibaPoints.map((uc) => {
        "type": "Feature",
        "geometry": {"type": "Point", "coordinates": [uc.lng, uc.lat]},
        "properties": {
          "type": "uc_curitiba",
          "total_ucs": uc.totalUcs,
          "is_building": uc.isBuilding,
        },
      }).toList(),
    };

    capacitoresGeoJson = {
      "type": "FeatureCollection",
      "features": capacitorPoints
          .where((cp) => cp['lat'] != null && cp['lng'] != null)
          .map((cp) => {
            "type": "Feature",
            "geometry": {
              "type": "Point",
              "coordinates": [cp['lng'], cp['lat']],
            },
            "properties": {
              "id": cp['id'],
              "type": "capacitor",
              "name": cp['name'],
              "banco": cp['banco'],
            },
          })
          .toList(),
    };

    polylinesGeoJson = {
      "type": "FeatureCollection",
      "features": polylines.map((line) => {
        "type": "Feature",
        "geometry": {
          "type": "LineString",
          "coordinates": line.map((p) => [p.longitude, p.latitude]).toList(),
        },
        "properties": {},
      }).toList(),
    };

    searchHighlightGeoJson = {
      "type": "FeatureCollection",
      "features": searchedLocation != null
          ? [
              {
                "type": "Feature",
                "geometry": {
                  "type": "Point",
                  "coordinates": [searchedLocation!.longitude, searchedLocation!.latitude],
                },
                "properties": {"type": "search_highlight"},
              }
            ]
          : [],
    };

    final isRoutePreview = currentRouteDetails != null && !isNavigating;

    originHighlightGeoJson = {
      "type": "FeatureCollection",
      "features": (originLocation != null && isRoutePreview)
          ? [
              {
                "type": "Feature",
                "geometry": {
                  "type": "Point",
                  "coordinates": [originLocation!.longitude, originLocation!.latitude],
                },
                "properties": {
                  "type": "origin_highlight",
                  "bearing": originHeading,
                },
              }
            ]
          : [],
    };

    carGeoJson = {
      "type": "FeatureCollection",
      "features": originLocation != null
          ? [
              {
                "type": "Feature",
                "geometry": {
                  "type": "Point",
                  "coordinates": [originLocation!.longitude, originLocation!.latitude],
                },
                "properties": {
                  "type": "car",
                  "bearing": originHeading,
                },
              }
            ]
          : [],
    };

    routeWaypointsGeoJson = {
      "type": "FeatureCollection",
      "features": isNavigating
          ? (routeWaypoints.length > 1
              ? [
                  {
                    "type": "Feature",
                    "geometry": {
                      "type": "Point",
                      "coordinates": [
                        routeWaypoints.last.longitude,
                        routeWaypoints.last.latitude,
                      ],
                    },
                    "properties": {
                      "type": "destination",
                      "icon": "icon-pin-destination",
                    },
                  }
                ]
              : [])
          : routeWaypoints.asMap().entries.where((entry) => entry.key > 0).map((entry) {
              final idx = entry.key;
              final pt = entry.value;
              final isLast = idx == routeWaypoints.length - 1;

              return {
                "type": "Feature",
                "geometry": {
                  "type": "Point",
                  "coordinates": [pt.longitude, pt.latitude],
                },
                "properties": {
                  "type": isLast ? "destination" : "waypoint",
                  "icon": isLast ? "icon-pin-destination" : "icon-pin-waypoint",
                },
              };
            }).toList(),
    };
  }

  MapsState copyWith({
    List<SubestacaoModel>? subestacoes,
    List<ChaveModel>? chaves,
    List<TransformadorModel>? transformadores,
    List<AlimentadorModel>? postes,
    List<UcMarkerPoint>? ucCuritibaPoints,
    List<Map<String, dynamic>>? capacitorPoints,
    List<List<LatLng>>? polylines,
    List<List<LatLng>>? polygons,
    List<LatLng>? routeWaypoints,
    LatLng? searchedLocation,
    LatLng? originLocation,
    double? originHeading,
    RouteDetailsEntity? currentRouteDetails,
    bool clearRouteDetails = false,
    bool? isNavigating,
    int? currentStepIndex,
    String? destinationTitle,
    bool? hasArrived,
    bool? isCameraTrackingCar,
    bool? isMockNavigationEnabled,
    bool clearOrigin = false,
    bool? isLoading,
    bool? isRoutingLoading,
    bool? loadActiveRoads,
    bool? showCapacitors,
    bool? showUcCuritibaLayer,
    bool? showSubestations,
    bool? showChaves,
    bool? showTransformadores,
    bool? showPostes,
  }) {
    return MapsState(
      subestacoes: subestacoes ?? this.subestacoes,
      chaves: chaves ?? this.chaves,
      transformadores: transformadores ?? this.transformadores,
      postes: postes ?? this.postes,
      ucCuritibaPoints: ucCuritibaPoints ?? this.ucCuritibaPoints,
      capacitorPoints: capacitorPoints ?? this.capacitorPoints,
      polylines: polylines ?? this.polylines,
      polygons: polygons ?? this.polygons,
      routeWaypoints: routeWaypoints ?? this.routeWaypoints,
      searchedLocation: searchedLocation ?? this.searchedLocation,
      originLocation: clearOrigin ? null : (originLocation ?? this.originLocation),
      originHeading: originHeading ?? this.originHeading,
      currentRouteDetails: clearRouteDetails
          ? null
          : (currentRouteDetails ?? this.currentRouteDetails),
      isNavigating: isNavigating ?? this.isNavigating,
      currentStepIndex: currentStepIndex ?? this.currentStepIndex,
      destinationTitle: destinationTitle ?? this.destinationTitle,
      hasArrived: hasArrived ?? this.hasArrived,
      isCameraTrackingCar: isCameraTrackingCar ?? this.isCameraTrackingCar,
      isMockNavigationEnabled:
          isMockNavigationEnabled ?? this.isMockNavigationEnabled,
      isLoading: isLoading ?? this.isLoading,
      isRoutingLoading: isRoutingLoading ?? this.isRoutingLoading,
      loadActiveRoads: loadActiveRoads ?? this.loadActiveRoads,
      showCapacitors: showCapacitors ?? this.showCapacitors,
      showUcCuritibaLayer: showUcCuritibaLayer ?? this.showUcCuritibaLayer,
      showSubestations: showSubestations ?? this.showSubestations,
      showChaves: showChaves ?? this.showChaves,
      showTransformadores: showTransformadores ?? this.showTransformadores,
      showPostes: showPostes ?? this.showPostes,
    );
  }
}

@riverpod
class MapsViewModel extends _$MapsViewModel {
  final Map<String, AlimentadorModel> _cachedPostes = {};
  final Map<String, ChaveModel> _cachedChaves = {};
  final Map<String, TransformadorModel> _cachedTransformadores = {};
  final Map<String, SubestacaoModel> _cachedSubestacoes = {};

  Timer? _debounceTimer;
  Timer? _mockNavTimer;
  int _mockPointIndex = 0;

  MapLibreMapController? _mapController;
  MapLibreMapController? get mapController => _mapController;

  void setMapController(MapLibreMapController controller) {
    _mapController = controller;
  }

  @override
  MapsState build() {
    ref.onDispose(() {
      _debounceTimer?.cancel();
      _mockNavTimer?.cancel();
    });
    Future.microtask(() {
      initializeCapacitors();
      loadSubestacoes();
    });
    return MapsState(isLoading: true);
  }

  Future<List<UcCuritibaModel>> fetchUcsAtCoordinate(
    double lat,
    double lng,
  ) async {
    try {
      final ucRepo = ref.read(ucCuritibaRepositoryProvider);
      return await ucRepo.getUcsAtCoordinate(lat, lng);
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao buscar UCs nas coordenadas ($lat, $lng): $e');
      return const [];
    }
  }

  void onCameraIdle(
    LatLngBounds bounds,
    double zoom, {
    void Function(double lat, double lng)? onUcTap,
    void Function(ChaveModel chave)? onChaveTap,
    void Function(TransformadorModel transf)? onTransformadorTap,
    void Function(AlimentadorModel poste)? onPosteTap,
  }) {
    if (state.isNavigating || state.currentRouteDetails != null) return;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 250), () {
      loadChavesInViewport(bounds, zoom, onChaveTap: onChaveTap);
      loadTransformadoresInViewport(
        bounds,
        zoom,
        onTransformadorTap: onTransformadorTap,
      );
      loadPostesInViewport(bounds, zoom, onPosteTap: onPosteTap);
      if (state.showUcCuritibaLayer) {
        loadUcMarkersInViewport(bounds, zoom, onMarkerTap: onUcTap);
      }
    });
  }

  void toggleLoadActiveRoads() {
    state = state.copyWith(loadActiveRoads: !state.loadActiveRoads);
  }

  void toggleCapacitors() {
    state = state.copyWith(showCapacitors: !state.showCapacitors);
  }

  void toggleUcCuritibaLayer() {
    state = state.copyWith(showUcCuritibaLayer: !state.showUcCuritibaLayer);
  }

  void togglePostes() {
    final newValue = !state.showPostes;
    state = state.copyWith(
      showPostes: newValue,
      postes: newValue ? _cachedPostes.values.toList() : [],
    );
  }

  void toggleSubestations() {
    final newValue = !state.showSubestations;
    state = state.copyWith(
      showSubestations: newValue,
      subestacoes: newValue ? _cachedSubestacoes.values.toList() : [],
    );
  }

  void toggleChaves() {
    final newValue = !state.showChaves;
    state = state.copyWith(
      showChaves: newValue,
      chaves: newValue ? _cachedChaves.values.toList() : [],
    );
  }

  void toggleTransformadores() {
    final newValue = !state.showTransformadores;
    state = state.copyWith(
      showTransformadores: newValue,
      transformadores: newValue ? _cachedTransformadores.values.toList() : [],
    );
  }

  void drawRouteOnMap(List<LatLng> points, Color routeColor) {
    state = state.copyWith(polylines: [points]);
  }

  void clearRouteOnMap() {
    state = state.copyWith(
      polylines: [],
      clearOrigin: true,
      routeWaypoints: [],
      searchedLocation: null,
    );
  }

  void focusLocationOnMap(
    LatLng location, {
    double zoom = 16.5,
    double topPaddingPixels = 160.0,
  }) {
    state = state.copyWith(searchedLocation: location);

    final safeZoom = zoom.clamp(3.0, 22.0);
    final rad = location.latitude * math.pi / 180.0;
    final latOffset = (topPaddingPixels / 2.0) *
        (360.0 / (256.0 * math.pow(2, safeZoom) * math.cos(rad)));

    final targetWithOffset = LatLng(
      location.latitude + latOffset,
      location.longitude,
    );

    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(targetWithOffset, safeZoom),
    );
  }

  Future<RouteDetailsEntity?> traceRouteToDestination({
    required LatLng origin,
    required LatLng destination,
    required Color routeColor,
    String destinationTitle = '',
  }) async {
    if (state.isRoutingLoading) return null;
    state = state.copyWith(isRoutingLoading: true);

    try {
      final osrm = ref.read(osrmDatasourceProvider);
      final routeDetails = await osrm
          .fetchRouteDetails(
            origin: origin,
            destination: destination,
          )
          .timeout(const Duration(seconds: 10));

      if (routeDetails != null && routeDetails.points.isNotEmpty) {
        state = state.copyWith(
          polylines: [routeDetails.points],
          originLocation: origin,
          searchedLocation: destination,
          routeWaypoints: [origin, destination],
          currentRouteDetails: routeDetails,
          destinationTitle: destinationTitle,
          isNavigating: false,
          hasArrived: false,
          currentStepIndex: 0,
        );
        _mapController?.animateCamera(
          CameraUpdate.newLatLngBounds(
            LatLngBounds(
              southwest: LatLng(
                origin.latitude < destination.latitude ? origin.latitude : destination.latitude,
                origin.longitude < destination.longitude ? origin.longitude : destination.longitude,
              ),
              northeast: LatLng(
                origin.latitude > destination.latitude ? origin.latitude : destination.latitude,
                origin.longitude > destination.longitude ? origin.longitude : destination.longitude,
              ),
            ),
            left: 60,
            top: 200,
            right: 60,
            bottom: 80,
          ),
        );
        return routeDetails;
      }
    } on TimeoutException {
      debugPrint('[MapsViewModel] Timeout geral ao traçar rota.');
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao traçar rota OSRM: $e');
    } finally {
      state = state.copyWith(isRoutingLoading: false);
    }
    return null;
  }

  void toggleMockNavigation() {
    final newValue = !state.isMockNavigationEnabled;
    state = state.copyWith(isMockNavigationEnabled: newValue);
    if (state.isNavigating) {
      if (newValue) {
        _startMockNavigationTimer();
      } else {
        _stopMockNavigationTimer();
      }
    }
  }

  void _stopMockNavigationTimer() {
    _mockNavTimer?.cancel();
    _mockNavTimer = null;
    _mockPointIndex = 0;
  }

  void _startMockNavigationTimer() {
    _stopMockNavigationTimer();
    final routePoints = state.currentRouteDetails?.points;
    if (routePoints == null || routePoints.length < 2) return;

    _mockPointIndex = 0;
    _mockNavTimer = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      if (!state.isNavigating || state.currentRouteDetails == null) {
        timer.cancel();
        return;
      }

      final points = state.currentRouteDetails!.points;
      if (_mockPointIndex >= points.length) {
        timer.cancel();
        state = state.copyWith(
          isNavigating: false,
          hasArrived: true,
        );
        return;
      }

      final currentPos = points[_mockPointIndex];
      double heading = state.originHeading;

      if (_mockPointIndex < points.length - 1) {
        final nextPos = points[_mockPointIndex + 1];
        heading = Geolocator.bearingBetween(
          currentPos.latitude,
          currentPos.longitude,
          nextPos.latitude,
          nextPos.longitude,
        );
      }

      updateUserPosition(currentPos, heading: heading);

      // Verificação de chegada apenas próximo ao fim da rota para evitar cancelamento prematuro
      if (_mockPointIndex >= points.length - 3) {
        checkArrival(currentPos);
      }

      // Atualiza o passo da rota se estiver próximo do próximo passo
      final steps = state.currentRouteDetails!.steps;
      if (steps.isNotEmpty && state.currentStepIndex < steps.length - 1) {
        final nextStep = steps[state.currentStepIndex + 1];
        final distToNextStep = Geolocator.distanceBetween(
          currentPos.latitude,
          currentPos.longitude,
          nextStep.location.latitude,
          nextStep.location.longitude,
        );
        if (distToNextStep < 30.0) {
          state = state.copyWith(currentStepIndex: state.currentStepIndex + 1);
        }
      }

      if (state.isCameraTrackingCar && _mapController != null) {
        final currentZoom = _mapController?.cameraPosition?.zoom ?? 18.0;
        final navTarget = _calculateNavigationTarget(currentPos, heading);
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: navTarget,
              zoom: currentZoom > 16.0 ? currentZoom : 18.0,
              tilt: 55.0,
              bearing: heading,
            ),
          ),
        );
      }

      _mockPointIndex++;
    });
  }

  LatLng _calculateNavigationTarget(LatLng carPos, double heading, {double distanceMeters = 25.0}) {
    final headingRad = heading * math.pi / 180.0;
    final latRad = carPos.latitude * math.pi / 180.0;
    final targetLat = carPos.latitude +
        (distanceMeters * math.cos(headingRad)) / 111320.0;
    final targetLng = carPos.longitude +
        (distanceMeters * math.sin(headingRad)) /
            (111320.0 * math.cos(latRad));
    return LatLng(targetLat, targetLng);
  }

  void startNavigation() {
    LatLng? startPos = state.originLocation;
    double startHeading = state.originHeading;

    final routePoints = state.currentRouteDetails?.points;
    if (routePoints != null && routePoints.isNotEmpty) {
      startPos = routePoints.first;
    }
    if (routePoints != null && routePoints.length >= 2) {
      startHeading = Geolocator.bearingBetween(
        routePoints[0].latitude,
        routePoints[0].longitude,
        routePoints[1].latitude,
        routePoints[1].longitude,
      );
    }

    state = state.copyWith(
      originLocation: startPos,
      originHeading: startHeading,
      isNavigating: true,
      hasArrived: false,
      isCameraTrackingCar: true,
      currentStepIndex: 0,
      showPostes: false,
      showTransformadores: false,
      showChaves: false,
      showSubestations: false,
      showCapacitors: false,
      showUcCuritibaLayer: false,
    );

    if (startPos != null && _mapController != null) {
      final navTarget = _calculateNavigationTarget(startPos, startHeading);
      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: navTarget,
            zoom: 18.0,
            tilt: 55.0,
            bearing: startHeading,
          ),
        ),
      );
    }

    if (state.isMockNavigationEnabled) {
      _startMockNavigationTimer();
    }
  }

  void stopNavigation() {
    _stopMockNavigationTimer();
    state = state.copyWith(
      isNavigating: false,
    );
  }

  void clearRoute() {
    _stopMockNavigationTimer();
    state = state.copyWith(
      polylines: [],
      routeWaypoints: [],
      clearRouteDetails: true,
      clearOrigin: true,
      isNavigating: false,
      hasArrived: false,
      destinationTitle: null,
      showPostes: true,
      showTransformadores: true,
      showChaves: true,
      showSubestations: true,
      showCapacitors: true,
      showUcCuritibaLayer: true,
    );
  }

  void zoomIn() {
    _mapController?.animateCamera(CameraUpdate.zoomIn());
  }

  void zoomOut() {
    _mapController?.animateCamera(CameraUpdate.zoomOut());
  }

  void toggleCameraTracking() {
    final newTracking = !state.isCameraTrackingCar;
    state = state.copyWith(
      isCameraTrackingCar: newTracking,
    );

    if (newTracking && state.originLocation != null && _mapController != null) {
      final zoom = state.isNavigating ? 17.5 : 16.5;
      final tilt = state.isNavigating ? 60.0 : 0.0;
      final bearing = state.isNavigating ? state.originHeading : 0.0;

      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: state.originLocation!,
            zoom: zoom,
            tilt: tilt,
            bearing: bearing,
          ),
        ),
      );
    }
  }

  void disableCameraTracking() {
    if (state.isCameraTrackingCar) {
      state = state.copyWith(isCameraTrackingCar: false);
    }
  }

  List<LatLng> get pendingWaypoints {
    if (state.routeWaypoints.length <= 1) return [];
    return state.routeWaypoints.sublist(1);
  }

  Future<void> startNextWaypointRoute() async {
    final pending = pendingWaypoints;
    if (pending.length < 2) {
      clearRoute();
      return;
    }
    await traceMultiPointRoute(
      waypoints: pending,
      destinationTitle: 'Próxima Etapa',
    );
    startNavigation();
  }

  void updateUserPosition(LatLng position, {double? heading}) {
    double resolvedHeading = heading ?? state.originHeading;
    if (heading == null && state.originLocation != null && state.originLocation != position) {
      resolvedHeading = Geolocator.bearingBetween(
        state.originLocation!.latitude,
        state.originLocation!.longitude,
        position.latitude,
        position.longitude,
      );
    }

    if (state.originLocation == position && state.originHeading == resolvedHeading) return;
    state = state.copyWith(
      originLocation: position,
      originHeading: resolvedHeading,
    );

    if (state.isCameraTrackingCar && _mapController != null) {
      if (state.isNavigating) {
        final currentZoom = _mapController?.cameraPosition?.zoom ?? 18.0;
        final navTarget = _calculateNavigationTarget(position, resolvedHeading);
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: navTarget,
              zoom: currentZoom > 16.0 ? currentZoom : 18.0,
              tilt: 55.0,
              bearing: resolvedHeading,
            ),
          ),
        );
      } else {
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: position,
              zoom: 16.5,
              tilt: 0.0,
              bearing: 0.0,
            ),
          ),
        );
      }
    }
  }

  void checkArrival(LatLng userLocation) {
    if (!state.isNavigating || state.hasArrived || state.searchedLocation == null) {
      return;
    }

    final distanceMeters = Geolocator.distanceBetween(
      userLocation.latitude,
      userLocation.longitude,
      state.searchedLocation!.latitude,
      state.searchedLocation!.longitude,
    );

    // Trigger arrival modal when within 25 meters of destination
    if (distanceMeters <= 25.0) {
      state = state.copyWith(
        isNavigating: false,
        hasArrived: true,
      );
    }
  }

  Future<RouteDetailsEntity?> traceMultiPointRoute({
    required List<LatLng> waypoints,
    String destinationTitle = 'Rota Planejada',
  }) async {
    if (waypoints.length < 2) return null;
    if (state.isRoutingLoading) return null;
    state = state.copyWith(isRoutingLoading: true);

    try {
      final osrm = ref.read(osrmDatasourceProvider);
      final routeDetails = await osrm
          .fetchMultiPointRouteDetails(waypoints: waypoints)
          .timeout(const Duration(seconds: 10));

      if (routeDetails != null && routeDetails.points.isNotEmpty) {
        state = state.copyWith(
          polylines: [routeDetails.points],
          originLocation: waypoints.first,
          searchedLocation: waypoints.last,
          routeWaypoints: waypoints,
          currentRouteDetails: routeDetails,
          destinationTitle: destinationTitle,
          isNavigating: false,
          hasArrived: false,
          currentStepIndex: 0,
        );

        double minLat = waypoints.first.latitude;
        double maxLat = waypoints.first.latitude;
        double minLng = waypoints.first.longitude;
        double maxLng = waypoints.first.longitude;

        for (final p in waypoints) {
          if (p.latitude < minLat) minLat = p.latitude;
          if (p.latitude > maxLat) maxLat = p.latitude;
          if (p.longitude < minLng) minLng = p.longitude;
          if (p.longitude > maxLng) maxLng = p.longitude;
        }

        _mapController?.animateCamera(
          CameraUpdate.newLatLngBounds(
            LatLngBounds(
              southwest: LatLng(minLat, minLng),
              northeast: LatLng(maxLat, maxLng),
            ),
            left: 60,
            top: 200,
            right: 60,
            bottom: 80,
          ),
        );
        return routeDetails;
      }
    } on TimeoutException {
      debugPrint('[MapsViewModel] Timeout geral ao traçar rota multi-ponto.');
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao traçar rota multi-ponto OSRM: $e');
    } finally {
      state = state.copyWith(isRoutingLoading: false);
    }
    return null;
  }

  Future<void> loadSubestacoes() async {
    try {
      final repository = ref.read(subestacaoRepositoryProvider);
      final list = await repository.getSubestacoes();
      for (final s in list) {
        _cachedSubestacoes[s.id] = s;
      }
      state = state.copyWith(subestacoes: _cachedSubestacoes.values.toList());
      debugPrint('[MapsViewModel] Carregadas ${list.length} subestações do SQLite');
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao carregar subestações do SQLite: $e');
    }
  }

  Future<void> loadViewportData(LatLngBounds bounds, double zoom) async {
    debugPrint('[MapsViewModel] Carregando dados no viewport inicial (zoom: $zoom)...');
    await Future.wait([
      loadChavesInViewport(bounds, zoom),
      loadTransformadoresInViewport(bounds, zoom),
      loadPostesInViewport(bounds, zoom),
      if (state.showUcCuritibaLayer) loadUcMarkersInViewport(bounds, zoom),
    ]);
  }

  Future<void> loadUcMarkersInViewport(
    LatLngBounds bounds,
    double zoom, {
    Function(double lat, double lng)? onMarkerTap,
  }) async {
    if (!state.showUcCuritibaLayer || zoom < 15.0) {
      if (state.ucCuritibaPoints.isNotEmpty) {
        state = state.copyWith(ucCuritibaPoints: []);
      }
      return;
    }
    try {
      final repo = ref.read(ucCuritibaRepositoryProvider);
      final list = await repo.getMarkerPointsInBounds(
        minLat: bounds.southwest.latitude,
        maxLat: bounds.northeast.latitude,
        minLng: bounds.southwest.longitude,
        maxLng: bounds.northeast.longitude,
        zoom: zoom,
      );
      state = state.copyWith(ucCuritibaPoints: list);
      debugPrint('[MapsViewModel] Carregadas ${list.length} UCs no viewport');
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao carregar UCs no viewport: $e');
    }
  }

  Future<void> loadChavesInViewport(
    LatLngBounds bounds,
    double zoom, {
    Function(ChaveModel chave)? onChaveTap,
  }) async {
    if (!state.showChaves || zoom < 13.5) {
      if (state.chaves.isNotEmpty) {
        state = state.copyWith(chaves: []);
      }
      return;
    }
    try {
      final repo = ref.read(chavesRepositoryProvider);
      final list = await repo.getChavesInBounds(
        minLat: bounds.southwest.latitude,
        maxLat: bounds.northeast.latitude,
        minLng: bounds.southwest.longitude,
        maxLng: bounds.northeast.longitude,
      );
      for (final c in list) {
        final key = c.id.isNotEmpty ? c.id : '${c.latitude}_${c.longitude}';
        _cachedChaves[key] = c;
      }
      if (state.showChaves) {
        state = state.copyWith(chaves: _cachedChaves.values.toList());
      }
      debugPrint('[MapsViewModel] Carregadas ${list.length} chaves no viewport');
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao carregar chaves no viewport: $e');
    }
  }

  Future<void> loadTransformadoresInViewport(
    LatLngBounds bounds,
    double zoom, {
    Function(TransformadorModel transf)? onTransformadorTap,
  }) async {
    if (!state.showTransformadores || zoom < 14.0) {
      if (state.transformadores.isNotEmpty) {
        state = state.copyWith(transformadores: []);
      }
      return;
    }
    try {
      final repo = ref.read(transformadorRepositoryProvider);
      final list = await repo.getTransformadoresInBounds(
        minLat: bounds.southwest.latitude,
        maxLat: bounds.northeast.latitude,
        minLng: bounds.southwest.longitude,
        maxLng: bounds.northeast.longitude,
      );
      for (final t in list) {
        final key = t.id.isNotEmpty ? t.id : '${t.latitude}_${t.longitude}';
        _cachedTransformadores[key] = t;
      }
      if (state.showTransformadores) {
        state = state.copyWith(
          transformadores: _cachedTransformadores.values.toList(),
        );
      }
      debugPrint('[MapsViewModel] Carregados ${list.length} transformadores no viewport');
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao carregar transformadores no viewport: $e');
    }
  }

  Future<void> loadPostesInViewport(
    LatLngBounds bounds,
    double zoom, {
    Function(AlimentadorModel poste)? onPosteTap,
  }) async {
    if (!state.showPostes || zoom < 15.0) {
      if (state.postes.isNotEmpty) {
        state = state.copyWith(postes: []);
      }
      return;
    }
    try {
      final repo = ref.read(alimentadorRepositoryProvider);
      final list = await repo.getPostesInBounds(
        minLat: bounds.southwest.latitude,
        maxLat: bounds.northeast.latitude,
        minLng: bounds.southwest.longitude,
        maxLng: bounds.northeast.longitude,
      );
      for (final p in list) {
        final key = p.id.isNotEmpty ? p.id : '${p.latitude}_${p.longitude}';
        _cachedPostes[key] = p;
      }
      if (state.showPostes) {
        state = state.copyWith(postes: _cachedPostes.values.toList());
      }
      debugPrint('[MapsViewModel] Carregados ${list.length} postes no viewport');
    } catch (e) {
      debugPrint('[MapsViewModel] Erro ao carregar postes no viewport: $e');
    }
  }

  Future<void> initializeCapacitors() async {
    try {
      final capacitorRepo = ref.read(capacitorRepositoryProvider);
      final features = await capacitorRepo.getcapacitorMarkers();

      final List<List<LatLng>> uploadLines = [];
      final List<List<LatLng>> uploadPolygons = [];
      final List<Map<String, dynamic>> uploadCapacitors = [];

      for (final feature in features) {
        final geometry = (feature is Map ? feature['geometry'] : null) as Map<String, dynamic>?;
        if (geometry == null) continue;

        final type = geometry['type'] as String?;
        final coordinates = geometry['coordinates'] as List<dynamic>?;
        if (coordinates == null) continue;

        if (type == 'Point' && coordinates.length >= 2) {
          final double lng = (coordinates[0] as num).toDouble();
          final double lat = (coordinates[1] as num).toDouble();
          final properties = (feature is Map ? feature['properties'] : null) as Map<String, dynamic>? ?? {};
          final String id = (feature is Map ? feature['id']?.toString() : null) ?? properties['id']?.toString() ?? '';
          final String name = properties['name']?.toString() ?? properties['banco']?.toString() ?? 'Capacitor';

          uploadCapacitors.add({
            'id': id,
            'name': name,
            'lat': lat,
            'lng': lng,
            'banco': properties['banco']?.toString() ?? 'capacitor',
            'type': 'capacitor',
          });
        } else if (type == 'LineString') {
          final List<LatLng> pointsOfLine = coordinates.map((coord) {
            return LatLng(
              (coord[1] as num).toDouble(),
              (coord[0] as num).toDouble(),
            );
          }).toList();
          uploadLines.add(pointsOfLine);
        } else if (type == 'Polygon') {
          if (coordinates.isEmpty || coordinates[0] is! List) continue;
          final List<LatLng> pontosDoPoligono = (coordinates[0] as List).map((
            coord,
          ) {
            return LatLng(
              (coord[1] as num).toDouble(),
              (coord[0] as num).toDouble(),
            );
          }).toList();
          uploadPolygons.add(pontosDoPoligono);
        }
      }

      state = state.copyWith(
        polylines: uploadLines,
        polygons: uploadPolygons,
        capacitorPoints: uploadCapacitors,
        loadActiveRoads: true,
        showCapacitors: true,
        isLoading: false,
      );
      debugPrint('[MapsViewModel] Carga inicial de capacitores efetuada com sucesso! (${uploadCapacitors.length} pontos, ${uploadLines.length} linhas)');
    } catch (e) {
      state = state.copyWith(isLoading: false);
      debugPrint("[MapsViewModel] Erro no carregamento inicial: $e");
    }
  }

  SubestacaoModel? getSubestacaoById(String id) => _cachedSubestacoes[id];
  ChaveModel? getChaveById(String id) => _cachedChaves[id];
  TransformadorModel? getTransformadorById(String id) => _cachedTransformadores[id];
  AlimentadorModel? getPosteById(String id) => _cachedPostes[id];

  void setSearchedLocation(LatLng? location) {
    state = state.copyWith(searchedLocation: location);
  }

  GroupedAssetsAtLocation getGroupedAssetsAtCoordinate({
    required double lat,
    required double lng,
    List<String> queriedIds = const [],
    List<UcCuritibaModel> ucs = const [],
  }) {
    AlimentadorModel? poste;
    TransformadorModel? transformador;
    ChaveModel? chave;
    SubestacaoModel? subestacao;
    Map<String, dynamic>? capacitor;

    for (final id in queriedIds) {
      poste ??= _cachedPostes[id];
      transformador ??= _cachedTransformadores[id];
      chave ??= _cachedChaves[id];
      subestacao ??= _cachedSubestacoes[id];
      if (capacitor == null) {
        for (final cp in state.capacitorPoints) {
          if (cp['id']?.toString() == id) {
            capacitor = cp;
            break;
          }
        }
      }
    }

    const double threshold = 0.00015;
    bool isClose(double aLat, double aLng) =>
        (aLat - lat).abs() < threshold && (aLng - lng).abs() < threshold;

    if (poste == null) {
      for (final p in _cachedPostes.values) {
        if (isClose(p.latitude, p.longitude)) {
          poste = p;
          break;
        }
      }
    }
    if (transformador == null) {
      for (final t in _cachedTransformadores.values) {
        if (isClose(t.latitude, t.longitude)) {
          transformador = t;
          break;
        }
      }
    }
    if (chave == null) {
      for (final c in _cachedChaves.values) {
        if (isClose(c.latitude, c.longitude)) {
          chave = c;
          break;
        }
      }
    }

    return GroupedAssetsAtLocation(
      poste: poste,
      transformador: transformador,
      chave: chave,
      subestacao: subestacao,
      capacitor: capacitor,
      ucs: ucs,
    );
  }
}

class GroupedAssetsAtLocation {
  final List<AlimentadorModel> postes;
  final List<TransformadorModel> transformadores;
  final List<ChaveModel> chaves;
  final List<SubestacaoModel> subestacoes;
  final List<Map<String, dynamic>> capacitores;
  final List<UcCuritibaModel> ucs;

  AlimentadorModel? get poste => postes.isNotEmpty ? postes.first : null;
  TransformadorModel? get transformador => transformadores.isNotEmpty ? transformadores.first : null;
  ChaveModel? get chave => chaves.isNotEmpty ? chaves.first : null;
  SubestacaoModel? get subestacao => subestacoes.isNotEmpty ? subestacoes.first : null;
  Map<String, dynamic>? get capacitor => capacitores.isNotEmpty ? capacitores.first : null;

  GroupedAssetsAtLocation({
    List<AlimentadorModel>? postes,
    List<TransformadorModel>? transformadores,
    List<ChaveModel>? chaves,
    List<SubestacaoModel>? subestacoes,
    List<Map<String, dynamic>>? capacitores,
    this.ucs = const [],
    AlimentadorModel? poste,
    TransformadorModel? transformador,
    ChaveModel? chave,
    SubestacaoModel? subestacao,
    Map<String, dynamic>? capacitor,
  })  : postes = (postes != null && postes.isNotEmpty)
            ? postes
            : (poste != null ? [poste] : const []),
        transformadores = (transformadores != null && transformadores.isNotEmpty)
            ? transformadores
            : (transformador != null ? [transformador] : const []),
        chaves = (chaves != null && chaves.isNotEmpty)
            ? chaves
            : (chave != null ? [chave] : const []),
        subestacoes = (subestacoes != null && subestacoes.isNotEmpty)
            ? subestacoes
            : (subestacao != null ? [subestacao] : const []),
        capacitores = (capacitores != null && capacitores.isNotEmpty)
            ? capacitores
            : (capacitor != null ? [capacitor] : const []);

  bool get isMultiAsset => totalAssetCount > 1;

  int get totalAssetCount =>
      postes.length +
      transformadores.length +
      chaves.length +
      subestacoes.length +
      capacitores.length +
      (ucs.isNotEmpty && postes.isEmpty ? 1 : 0);

  int get activeTabCount =>
      (postes.isNotEmpty ? 1 : 0) +
      (transformadores.isNotEmpty ? 1 : 0) +
      (chaves.isNotEmpty ? 1 : 0) +
      (subestacoes.isNotEmpty ? 1 : 0) +
      (capacitores.isNotEmpty ? 1 : 0) +
      (ucs.isNotEmpty && postes.isEmpty ? 1 : 0);
}
