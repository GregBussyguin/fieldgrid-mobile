import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/search_result_entity.dart';
import 'package:fieldgrid_mobile/features/home/domain/usecases/search_asset_or_coordinate_use_case.dart';

import '../viewmodels/maps_viewmodel.dart';

class WaypointTarget {
  final LatLng location;
  final String? label;

  const WaypointTarget({required this.location, this.label});
}

final pendingWaypointProvider = StateProvider<WaypointTarget?>((ref) => null);

class MapSearchBarWidget extends ConsumerStatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;
  final VoidCallback onMenuPressed;
  final bool isRoutePlannerActive;
  final VoidCallback onToggleRoutePlanner;
  final LatLng currentLocation;
  final Function(List<LatLng> waypoints) onTraceRoute;
  final VoidCallback onClearRoute;

  const MapSearchBarWidget({
    super.key,
    required this.controller,
    required this.onSearch,
    required this.onMenuPressed,
    required this.isRoutePlannerActive,
    required this.onToggleRoutePlanner,
    required this.currentLocation,
    required this.onTraceRoute,
    required this.onClearRoute,
  });

  @override
  ConsumerState<MapSearchBarWidget> createState() => _MapSearchBarWidgetState();
}

class _MapSearchBarWidgetState extends ConsumerState<MapSearchBarWidget> {
  late final List<TextEditingController> _routeControllers;

  @override
  void initState() {
    super.initState();
    _routeControllers = [
      TextEditingController(text: 'Sua localização'),
      TextEditingController(),
    ];
  }

  @override
  void dispose() {
    for (final c in _routeControllers) {
      c.dispose();
    }
    super.dispose();
  }

  /// Adiciona waypoint diretamente ao clicar em marcador no mapa
  void addWaypoint({required LatLng location, String? label}) {
    final formattedText = label != null && label.isNotEmpty
        ? '$label (${location.latitude.toStringAsFixed(5)}, ${location.longitude.toStringAsFixed(5)})'
        : '${location.latitude.toStringAsFixed(5)}, ${location.longitude.toStringAsFixed(5)}';

    setState(() {
      for (final controller in _routeControllers) {
        if (controller.text.trim().isEmpty) {
          controller.text = formattedText;
          ref.read(mapsViewModelProvider.notifier).focusLocationOnMap(location);
          return;
        }
      }

      if (_routeControllers.length < 8) {
        _routeControllers.add(TextEditingController(text: formattedText));
      } else {
        _routeControllers.last.text = formattedText;
      }
      ref.read(mapsViewModelProvider.notifier).focusLocationOnMap(location);
    });
  }

  void _addWaypointField() {
    if (_routeControllers.length >= 8) return;
    setState(() {
      _routeControllers.add(TextEditingController());
    });
  }

  void _removeWaypointField(int index) {
    if (_routeControllers.length <= 2) return;
    final removed = _routeControllers.removeAt(index);
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      removed.dispose();
    });
  }

  void _swapOriginDestination() {
    if (_routeControllers.length < 2) return;
    setState(() {
      final firstText = _routeControllers.first.text;
      final lastText = _routeControllers.last.text;
      _routeControllers.first.text = lastText;
      _routeControllers.last.text = firstText;
    });
  }

  void _resetOriginToGps() {
    setState(() {
      _routeControllers[0].text = 'Sua localização';
    });
  }

  Future<void> _onTracePressed() async {
    final List<LatLng> waypoints = [];
    final searchUseCase = ref.read(searchAssetOrCoordinateUseCaseProvider);

    for (final controller in _routeControllers) {
      final text = controller.text.trim();
      if (text.isEmpty) continue;

      LatLng? location;

      if (text.toLowerCase().contains('sua localização') ||
          text.toLowerCase().contains('sua localizacao') ||
          text.toLowerCase().contains('meu gps')) {
        location = widget.currentLocation;
      } else {
        // 1. Tenta extrair coordenadas diretamente do texto no formato lat, lng
        final regExp = RegExp(r'(-?\d+\.\d+),\s*(-?\d+\.\d+)');
        final match = regExp.firstMatch(text);

        if (match != null) {
          final lat = double.tryParse(match.group(1)!);
          final lng = double.tryParse(match.group(2)!);
          if (lat != null && lng != null) {
            location = LatLng(lat, lng);
          }
        }

        // 2. Se não encontrou coordenadas no texto, pesquisa por ID de ativo no SearchAssetOrCoordinateUseCase
        if (location == null) {
          final result = await searchUseCase(text);
          location = switch (result) {
            SearchResultCoordinate(:final location) => location,
            SearchResultUc(:final location) => location,
            SearchResultCapacitor(:final location) => location,
            SearchResultChave(:final location) => location,
            SearchResultTransformador(:final location) => location,
            SearchResultAlimentador(:final location) => location,
            SearchResultNotFound() => null,
          };
        }
      }

      if (location != null) {
        waypoints.add(location);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Ativo ou coordenada "$text" não encontrado.'),
            ),
          );
        }
        return;
      }
    }

    if (waypoints.length >= 2) {
      widget.onTraceRoute(waypoints);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Informe ao menos 2 pontos válidos (IDs de ativos ou coordenadas)'),
          ),
        );
      }
    }
  }

  Future<void> _onFieldTapped(int index) async {
    if (index >= _routeControllers.length) return;
    final text = _routeControllers[index].text.trim();
    if (text.isEmpty) return;

    if (text.toLowerCase().contains('sua localização') ||
        text.toLowerCase().contains('sua localizacao') ||
        text.toLowerCase().contains('meu gps')) {
      ref.read(mapsViewModelProvider.notifier).focusLocationOnMap(widget.currentLocation);
      return;
    }

    final searchUseCase = ref.read(searchAssetOrCoordinateUseCaseProvider);
    LatLng? location;

    final regExp = RegExp(r'(-?\d+\.\d+),\s*(-?\d+\.\d+)');
    final match = regExp.firstMatch(text);
    if (match != null) {
      final lat = double.tryParse(match.group(1)!);
      final lng = double.tryParse(match.group(2)!);
      if (lat != null && lng != null) {
        location = LatLng(lat, lng);
      }
    }

    if (location == null) {
      final result = await searchUseCase(text);
      location = switch (result) {
        SearchResultCoordinate(:final location) => location,
        SearchResultUc(:final location) => location,
        SearchResultCapacitor(:final location) => location,
        SearchResultChave(:final location) => location,
        SearchResultTransformador(:final location) => location,
        SearchResultAlimentador(:final location) => location,
        SearchResultNotFound() => null,
      };
    }

    if (location != null) {
      ref.read(mapsViewModelProvider.notifier).focusLocationOnMap(location);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<WaypointTarget?>(pendingWaypointProvider, (previous, next) {
      if (next != null) {
        addWaypoint(location: next.location, label: next.label);
        ref.read(pendingWaypointProvider.notifier).state = null;
      }
    });

    final colors = context.copelColors;

    if (widget.isRoutePlannerActive) {
      return GeofieldRoutePlannerPanel(
        routeControllers: _routeControllers,
        onAddWaypoint: _addWaypointField,
        onRemoveWaypoint: _removeWaypointField,
        onSwapOriginDestination: _swapOriginDestination,
        onTraceRoute: _onTracePressed,
        onClearRoute: () {
          widget.onClearRoute();
          setState(() {
            _routeControllers[0].text = 'Sua localização';
            for (var i = 1; i < _routeControllers.length; i++) {
              _routeControllers[i].clear();
            }
          });
        },
        onFieldTapped: _onFieldTapped,
        onClose: widget.onToggleRoutePlanner,
        onResetOriginToGps: _resetOriginToGps,
      );
    }

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadius2xs),
      child: CopelTextField.regular(
        label: '',
        controller: widget.controller,
        placeholder: HomeStrings.searchPlaceholder,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => widget.onSearch(),
        leftIcon: CopelIconsSvg.menuHamburguer(
          color: colors.primaryAction,
        ),
        onLeftIconTap: widget.onMenuPressed,
        rightIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                Icons.alt_route_rounded,
                color: colors.textSecondary,
                size: 22,
              ),
              onPressed: widget.onToggleRoutePlanner,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
            const SizedBox(width: CopelSpacings.spacingXs),
            IconButton(
              icon: Icon(
                Icons.search,
                color: colors.primaryAction,
                size: 22,
              ),
              onPressed: widget.onSearch,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ),
    );
  }
}
