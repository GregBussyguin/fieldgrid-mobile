import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/maps_viewmodel.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/user_location_viewmodel.dart';
import 'package:fieldgrid_mobile/core/config/map_styles.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/home_bottom_sheets_extension.dart';
import 'package:fieldgrid_mobile/features/home/presentation/helpers/map_feature_picker.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/search_result_entity.dart';
import 'package:fieldgrid_mobile/features/home/domain/usecases/search_asset_or_coordinate_use_case.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/chave_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/transformador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/alimentador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/subestacao_model.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/map_search_bar_widget.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/map_controls_widget.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/geofield_drawer_widget.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/map_marker_layer_overlay.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/map_loading_overlay.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/navigation_overlay_widget.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/route_preview_bottom_sheet.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  MapLibreMapController? _mapController;
  final TextEditingController _coordinateController = TextEditingController();
  LatLng _currentLocation = const LatLng(-25.4296, -49.2713);
  bool _sourcesInitialized = false;
  bool _showRoutePlanner = false;
  bool _is3DNavigationMode = false;
  DateTime? _lastHandledTapTime;
  Offset? _pointerDownPos;
  int? _pointerDownTime;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(mapsViewModelProvider.notifier).initializeCapacitors();
      ref.read(mapsViewModelProvider.notifier).loadSubestacoes();
    });
  }

  @override
  void dispose() {
    _coordinateController.dispose();
    super.dispose();
  }

  void _onMapCreated(MapLibreMapController controller) {
    _mapController = controller;
    ref.read(mapsViewModelProvider.notifier).setMapController(controller);
  }

  void _onStyleLoaded() async {
    if (_mapController != null) {
      try {
        final bounds = await _mapController!.getVisibleRegion();
        final pos = _mapController!.cameraPosition;
        final zoom = pos?.zoom ?? 14.0;
        setState(() {
          _sourcesInitialized = true;
        });
        ref.read(mapsViewModelProvider.notifier).loadViewportData(bounds, zoom);
      } catch (e) {
        debugPrint("[HomePage] Erro ao carregar viewport inicial: $e");
      }
    }
  }

  void _onCameraIdle() async {
    if (_mapController == null) return;
    try {
      final bounds = await _mapController!.getVisibleRegion();
      final zoom = _mapController!.cameraPosition?.zoom ?? 14.0;
      ref.read(mapsViewModelProvider.notifier).onCameraIdle(
        bounds,
        zoom,
      );
    } catch (e) {
      debugPrint("[HomePage] Erro ao processar camera idle: $e");
    }
  }

  bool _isProcessingTap = false;
  bool _isTracingRoute = false;

  void _handleTap(math.Point<double> point, LatLng latLng) async {
    if (_isProcessingTap) return;
    final now = DateTime.now();
    if (_lastHandledTapTime != null &&
        now.difference(_lastHandledTapTime!).inMilliseconds < 500) {
      return;
    }
    _lastHandledTapTime = now;
    _isProcessingTap = true;
    try {
      await _onMapClick(point, latLng);
    } finally {
      _isProcessingTap = false;
    }
  }

  Future<void> _onMapClick(math.Point<double> point, LatLng latLng) async {
    if (_mapController == null || !mounted) return;

    try {
      debugPrint("[HomePage] _onMapClick recebido em point: $point, latLng: $latLng");
      final ratio = MediaQuery.of(context).devicePixelRatio;
      final grouped = await MapFeaturePicker.queryAssetsAtPoint(
        mapController: _mapController!,
        point: point,
        latLng: latLng,
        devicePixelRatio: ratio,
        ref: ref,
      );

      debugPrint("[HomePage] _onMapClick resultado: totalAssets=${grouped.totalAssetCount}, isMultiAsset=${grouped.isMultiAsset}");

      if (!mounted) return;

      if (_showRoutePlanner) {
        String? label;
        LatLng? targetLocation;

        if (grouped.transformador != null) {
          label = 'Transformador ${grouped.transformador!.id}';
          targetLocation = LatLng(grouped.transformador!.latitude, grouped.transformador!.longitude);
        } else if (grouped.chave != null) {
          label = 'Chave ${grouped.chave!.id}';
          targetLocation = LatLng(grouped.chave!.latitude, grouped.chave!.longitude);
        } else if (grouped.subestacao != null) {
          label = 'Subestação ${grouped.subestacao!.id}';
          targetLocation = LatLng(grouped.subestacao!.latitude, grouped.subestacao!.longitude);
        } else if (grouped.poste != null) {
          label = 'Poste ${grouped.poste!.id}';
          targetLocation = LatLng(grouped.poste!.latitude, grouped.poste!.longitude);
        } else if (grouped.capacitor != null) {
          label = 'Capacitor';
          targetLocation = latLng;
        } else if (grouped.ucs.isNotEmpty) {
          label = 'UC ${grouped.ucs.first.isnUc}';
          targetLocation = LatLng(grouped.ucs.first.latitude, grouped.ucs.first.longitude);
        }

        if (label != null && targetLocation != null) {
          ref.read(pendingWaypointProvider.notifier).state = WaypointTarget(
            location: targetLocation,
            label: label,
          );

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              duration: const Duration(seconds: 2),
              content: Text('$label adicionado à rota multipontos'),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              duration: Duration(seconds: 2),
              content: Text('Apenas marcadores de ativos do mapa podem ser selecionados para a rota.'),
            ),
          );
        }
        return;
      }

      String primaryAssetType = '';
      if (grouped.transformadores.isNotEmpty) {
        primaryAssetType = 'transformador';
      } else if (grouped.chaves.isNotEmpty) {
        primaryAssetType = 'chave';
      } else if (grouped.subestacoes.isNotEmpty) {
        primaryAssetType = 'subestacao';
      } else if (grouped.capacitores.isNotEmpty) {
        primaryAssetType = 'capacitor';
      } else if (grouped.postes.isNotEmpty) {
        primaryAssetType = 'poste';
      }

      if (grouped.isMultiAsset) {
        debugPrint("[HomePage] Exibindo modal multi-asset...");
        _showMultiAssetModal(grouped, primaryAssetType: primaryAssetType);
        return;
      }

      if (grouped.transformador != null) {
        debugPrint("[HomePage] Exibindo modal transformador: ${grouped.transformador!.id}");
        _showTransformadorDetailsModal(grouped.transformador!);
        return;
      }
      if (grouped.chave != null) {
        debugPrint("[HomePage] Exibindo modal chave: ${grouped.chave!.id}");
        _showChaveDetailsModal(grouped.chave!);
        return;
      }
      if (grouped.subestacao != null) {
        debugPrint("[HomePage] Exibindo modal subestacao: ${grouped.subestacao!.id}");
        _showSubestacaoDetailsModal(grouped.subestacao!);
        return;
      }
      if (grouped.capacitor != null) {
        debugPrint("[HomePage] Exibindo modal capacitor");
        final cap = grouped.capacitor!;
        final geometry = cap['geometry'] as Map<String, dynamic>? ?? {};
        final coords = (geometry['coordinates'] as List?) ?? [];
        final lat = coords.length >= 2 ? (coords[1] as num).toDouble() : latLng.latitude;
        final lng = coords.length >= 2 ? (coords[0] as num).toDouble() : latLng.longitude;
        _showAssetDetailsModal(
          cap,
          onNavigate: () => _traceRoute(lat, lng, destinationTitle: 'Capacitor'),
        );
        return;
      }
      if (grouped.poste != null) {
        debugPrint("[HomePage] Exibindo modal poste/alimentador: ${grouped.poste!.id}");
        _showAlimentadorDetailsModal(grouped.poste!, ucs: grouped.ucs);
        return;
      }
      if (grouped.ucs.isNotEmpty) {
        debugPrint("[HomePage] Exibindo modal UC (total: ${grouped.ucs.length})");
        _showUcDetailsModal(latLng.latitude, latLng.longitude, ucs: grouped.ucs);
        return;
      }

      debugPrint("[HomePage] Nenhum equipamento encontrado para o toque em $latLng");
    } catch (e, stack) {
      debugPrint("[HomePage] Erro ao consultar feição sob o clique: $e\n$stack");
    }
  }

  void _showMultiAssetModal(GroupedAssetsAtLocation grouped, {String primaryAssetType = ''}) {
    context.showMultiAssetDetails(
      grouped,
      primaryAssetType: primaryAssetType,
      onNavigateToLocation: (lat, lng) => _traceRoute(lat, lng),
    );
  }

  void _toggle3DNavigationMode() {
    setState(() {
      _is3DNavigationMode = !_is3DNavigationMode;
    });

    if (_mapController != null) {
      final mapsState = ref.read(mapsViewModelProvider);
      if (_is3DNavigationMode) {
        final heading = mapsState.originHeading;
        final carPos = mapsState.originLocation ?? _currentLocation;
        const distanceMeters = 25.0;
        final headingRad = heading * math.pi / 180.0;
        final latRad = carPos.latitude * math.pi / 180.0;
        final targetLat = carPos.latitude +
            (distanceMeters * math.cos(headingRad)) / 111320.0;
        final targetLng = carPos.longitude +
            (distanceMeters * math.sin(headingRad)) /
                (111320.0 * math.cos(latRad));

        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: LatLng(targetLat, targetLng),
              zoom: 18.0,
              tilt: 55.0,
              bearing: heading,
            ),
          ),
        );
      } else {
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: mapsState.originLocation ?? _currentLocation,
              zoom: 16.0,
              tilt: 0.0,
              bearing: 0.0,
            ),
          ),
        );
      }
    }
  }

  void _moveCamera(LatLng location, double zoom, {double topPaddingPixels = 160.0}) {
    if (_mapController != null) {
      final safeZoom = zoom.clamp(3.0, 22.0);
      final rad = location.latitude * math.pi / 180.0;
      final latOffset = (topPaddingPixels / 2.0) *
          (360.0 / (256.0 * math.pow(2, safeZoom) * math.cos(rad)));

      final targetWithOffset = LatLng(
        location.latitude + latOffset,
        location.longitude,
      );

      if (_is3DNavigationMode) {
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: targetWithOffset,
              zoom: safeZoom > 16.5 ? safeZoom : 17.5,
              tilt: 55.0,
              bearing: 0.0,
            ),
          ),
        );
      } else {
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: targetWithOffset,
              zoom: safeZoom,
              tilt: 0.0,
              bearing: 0.0,
            ),
          ),
        );
      }
    }
  }

  void _searchCoordinate() async {
    final text = _coordinateController.text.trim();
    if (text.isEmpty) return;

    final useCase = ref.read(searchAssetOrCoordinateUseCaseProvider);
    final result = await useCase(text);
    if (!mounted) return;

    FocusScope.of(context).unfocus();

    final location = switch (result) {
      SearchResultCoordinate(:final location) => location,
      SearchResultUc(:final location) => location,
      SearchResultCapacitor(:final location) => location,
      SearchResultChave(:final location) => location,
      SearchResultTransformador(:final location) => location,
      SearchResultAlimentador(:final location) => location,
      SearchResultNotFound() => null,
    };

    if (location == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(HomeStrings.assetNotFound),
        ),
      );
      return;
    }

    _moveCamera(location, 17.0);
    ref.read(mapsViewModelProvider.notifier).setSearchedLocation(location);

    switch (result) {
      case SearchResultCoordinate(:final label):
        _onSearchResultFound(location, label);
      case SearchResultUc(:final uc):
        _showUcDetailsModal(location.latitude, location.longitude, ucs: [uc]);
      case SearchResultCapacitor(:final capacitor):
        _showAssetDetailsModal(capacitor);
      case SearchResultChave(:final chave):
        _showChaveDetailsModal(chave);
      case SearchResultTransformador(:final transformador):
        _showTransformadorDetailsModal(transformador);
      case SearchResultAlimentador(:final alimentador):
        _showAlimentadorDetailsModal(alimentador);
      case SearchResultNotFound():
        break;
    }
  }

  void _showUcDetailsModal(double lat, double lng, {List<UcCuritibaModel>? ucs}) async {
    ref.read(mapsViewModelProvider.notifier).setSearchedLocation(LatLng(lat, lng));
    final dbUcs = await ref.read(mapsViewModelProvider.notifier).fetchUcsAtCoordinate(lat, lng);
    final resolvedUcs = dbUcs.isNotEmpty
        ? dbUcs
        : (ucs != null && ucs.isNotEmpty ? ucs : <UcCuritibaModel>[]);
    if (!mounted) return;

    if (resolvedUcs.isNotEmpty) {
      final firstUc = resolvedUcs.first;
      context.showUcDetails(
        resolvedUcs,
        onNavigate: () => _traceRoute(
          firstUc.latitude,
          firstUc.longitude,
          destinationTitle: 'UC ${firstUc.isnUc}',
        ),
      );
    }
  }

  void _showAssetDetailsModal(Map<String, dynamic> asset, {VoidCallback? onNavigate}) {
    context.showCapacitorDetails(asset, onNavigate: onNavigate);
  }

  void _onSearchResultFound(LatLng destinationLatLng, String assetTitle) {
    _moveCamera(destinationLatLng, 16.0);
    ref.read(mapsViewModelProvider.notifier).setSearchedLocation(destinationLatLng);
    context.showNavigationResult(
      assetTitle,
      () => _traceRoute(
        destinationLatLng.latitude,
        destinationLatLng.longitude,
        destinationTitle: assetTitle,
      ),
    );
  }

  void _showChaveDetailsModal(ChaveModel chave) {
    context.showChaveDetails(
      chave,
      () => _traceRoute(
        chave.latitude,
        chave.longitude,
        destinationTitle: 'Chave ${chave.cod}',
      ),
    );
  }

  void _showTransformadorDetailsModal(TransformadorModel transf) {
    context.showTransformadorDetails(
      transf,
      () => _traceRoute(
        transf.latitude,
        transf.longitude,
        destinationTitle: 'Transformador ${transf.cod}',
      ),
    );
  }

  void _showAlimentadorDetailsModal(AlimentadorModel poste, {List<UcCuritibaModel>? ucs}) async {
    final dbUcs = await ref.read(mapsViewModelProvider.notifier).fetchUcsAtCoordinate(
          poste.latitude,
          poste.longitude,
        );
    final resolvedUcs = dbUcs.isNotEmpty
        ? dbUcs
        : (ucs != null && ucs.isNotEmpty ? ucs : <UcCuritibaModel>[]);
    if (!mounted) return;

    context.showAlimentadorDetails(
      poste,
      resolvedUcs,
      () => _traceRoute(
        poste.latitude,
        poste.longitude,
        destinationTitle: 'Poste ${poste.cod}',
      ),
      onNavigateToUc: (uc) => _traceRoute(
        uc.latitude,
        uc.longitude,
        destinationTitle: 'UC ${uc.isnUc}',
      ),
    );
  }

  void _showSubestacaoDetailsModal(SubestacaoModel sub) {
    context.showSubestacaoDetails(
      sub,
      () => _traceRoute(
        sub.latitude,
        sub.longitude,
        destinationTitle: 'Subestação ${sub.nome}',
      ),
    );
  }

  Future<void> _traceRoute(double lat, double lng, {String destinationTitle = ''}) async {
    if (_isTracingRoute) return;
    setState(() {
      _isTracingRoute = true;
    });

    try {
      final routeDetails = await ref
          .read(mapsViewModelProvider.notifier)
          .traceRouteToDestination(
            origin: _currentLocation,
            destination: LatLng(lat, lng),
            routeColor: context.copelColors.brandSurface,
            destinationTitle: destinationTitle,
          );

      if (!mounted) return;

      if (routeDetails == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Não foi possível traçar a rota no momento. Tente novamente.',
            ),
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 4),
          ),
        );
        return;
      }

      setState(() {
        _showRoutePlanner = false;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isTracingRoute = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<bool>(
      mapsViewModelProvider.select((s) => s.hasArrived),
      (previous, hasArrived) {
        if (hasArrived) {
          final destTitle = ref.read(mapsViewModelProvider).destinationTitle ?? '';
          context.showDestinationArrival(
            destinationTitle: destTitle,
            onDismiss: () {
              ref.read(mapsViewModelProvider.notifier).clearRoute();
              setState(() {
                _is3DNavigationMode = false;
              });
              _moveCamera(_currentLocation, 16.0);
            },
          );
        }
      },
    );

    ref.listen<AsyncValue<LatLng>>(userLocationProvider, (previous, next) {
      next.whenData((location) {
        if (!mounted) return;
        final mapsState = ref.read(mapsViewModelProvider);
        if (mapsState.isNavigating && mapsState.isMockNavigationEnabled) return;

        final isFirstLocation = _currentLocation == const LatLng(-25.4296, -49.2713);
        setState(() {
          _currentLocation = location;
        });

        ref.read(mapsViewModelProvider.notifier).updateUserPosition(location);
        ref.read(mapsViewModelProvider.notifier).checkArrival(location);

        if (isFirstLocation) {
          _moveCamera(location, 16.0);
        }
      });
    });

    final mapsState = ref.watch(mapsViewModelProvider);
    final isLoading = mapsState.isLoading;

    return Scaffold(
      drawer: const GeofieldDrawerWidget(),
      body: Builder(
        builder: (builderContext) {
          return Stack(
            children: [
              Listener(
                behavior: HitTestBehavior.translucent,
                onPointerDown: (event) {
                  _pointerDownPos = event.localPosition;
                  _pointerDownTime = DateTime.now().millisecondsSinceEpoch;
                },
                onPointerMove: (event) {
                  if (mapsState.isCameraTrackingCar &&
                      event.delta.distance > 1.0) {
                    ref
                        .read(mapsViewModelProvider.notifier)
                        .disableCameraTracking();
                  }
                },
                onPointerUp: (event) async {
                  if (_pointerDownPos == null ||
                      _pointerDownTime == null ||
                      _mapController == null) {
                    return;
                  }
                  final dist = (event.localPosition - _pointerDownPos!).distance;
                  final duration =
                      DateTime.now().millisecondsSinceEpoch - _pointerDownTime!;
                  _pointerDownPos = null;
                  _pointerDownTime = null;

                  if (dist < 20.0 && duration < 400) {
                    final tapPoint = math.Point<double>(
                      event.localPosition.dx,
                      event.localPosition.dy,
                    );
                    try {
                      final latLng = await _mapController!.toLatLng(tapPoint);
                      _handleTap(tapPoint, latLng);
                    } catch (e) {
                      debugPrint(
                        '[HomePage] Erro ao converter ponto para LatLng: $e',
                      );
                    }
                  }
                },
                child: MapLibreMap(
                  key: const ValueKey('main_maplibre_map_widget'),
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(-25.4296, -49.2713),
                    zoom: 14.0,
                  ),
                  minMaxZoomPreference: const MinMaxZoomPreference(3.0, 18.0),
                  styleString: MapStyles.fastRasterStyle,
                  trackCameraPosition: true,
                  tiltGesturesEnabled: true,
                  rotateGesturesEnabled: true,
                  compassEnabled: false,
                  myLocationEnabled: !mapsState.isNavigating,
                  attributionButtonMargins: const math.Point(-100, -100),
                  onMapCreated: _onMapCreated,
                  onStyleLoadedCallback: _onStyleLoaded,
                  onMapClick: (point, latLng) => _handleTap(point, latLng),
                  onCameraIdle: _onCameraIdle,
                ),
              ),

              MapMarkerLayerOverlay(
                controller: _mapController,
                isStyleLoaded: _sourcesInitialized,
              ),

              if (!mapsState.isNavigating)
                Positioned(
                  top: MediaQuery.of(context).padding.top + CopelSpacings.spacingXs,
                  left: CopelSpacings.spacingSm,
                  right: CopelSpacings.spacingSm,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MapSearchBarWidget(
                        controller: _coordinateController,
                        onSearch: _searchCoordinate,
                        onMenuPressed: () => Scaffold.of(builderContext).openDrawer(),
                        isRoutePlannerActive: _showRoutePlanner,
                        onToggleRoutePlanner: () {
                          setState(() {
                            _showRoutePlanner = !_showRoutePlanner;
                            if (!_showRoutePlanner) {
                              ref.read(mapsViewModelProvider.notifier).clearRoute();
                            }
                          });
                        },
                        currentLocation: _currentLocation,
                        onTraceRoute: (waypoints) async {
                          final routeDetails = await ref
                              .read(mapsViewModelProvider.notifier)
                              .traceMultiPointRoute(
                                waypoints: waypoints,
                                destinationTitle:
                                    'Rota Planejada (${waypoints.length} pontos)',
                              );
                          if (!builderContext.mounted) return;
                          if (routeDetails != null) {
                            setState(() {
                              _showRoutePlanner = false;
                            });
                          } else {
                            ScaffoldMessenger.of(builderContext).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Não foi possível traçar a rota para os pontos selecionados.',
                                ),
                                behavior: SnackBarBehavior.floating,
                                duration: Duration(seconds: 4),
                              ),
                            );
                          }
                        },
                          onClearRoute: () {
                            ref.read(mapsViewModelProvider.notifier).clearRoute();
                            setState(() {
                              _is3DNavigationMode = false;
                            });
                            _moveCamera(_currentLocation, 16.0);
                          },
                        ),
                      ],
                    ),
                  ),

              if (!mapsState.isNavigating && mapsState.currentRouteDetails != null)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: GeofieldRoutePreviewPanel(
                    destinationTitle:
                        mapsState.destinationTitle ?? 'Rota para o Ativo',
                    routeDetails: mapsState.currentRouteDetails!,
                    onStartNavigation: () {
                      setState(() {
                        _showRoutePlanner = false;
                        _is3DNavigationMode = true;
                      });
                      ref.read(mapsViewModelProvider.notifier).startNavigation();
                    },
                    onCancel: () {
                      ref.read(mapsViewModelProvider.notifier).clearRoute();
                      setState(() {
                        _is3DNavigationMode = false;
                      });
                      _moveCamera(_currentLocation, 16.0);
                    },
                  ),
                ),

              if (!mapsState.isNavigating)
                Positioned(
                  bottom: mapsState.currentRouteDetails != null
                      ? 220
                      : CopelSpacings.spacingLg,
                  right: CopelSpacings.spacingSm,
                  child: MapControlsWidget(
                    mapController: _mapController,
                    isRoutePlannerActive: _showRoutePlanner,
                    is3DMode: _is3DNavigationMode,
                    onToggle3DNavigation: _toggle3DNavigationMode,
                    onToggleRoutePlanner: () {
                      setState(() {
                        _showRoutePlanner = !_showRoutePlanner;
                      });
                    },
                  ),
                ),

              if (mapsState.isNavigating)
                const NavigationOverlayWidget(),

              if (isLoading) const MapLoadingOverlay(),
            ],
          );
        },
      ),
    );
  }
}
