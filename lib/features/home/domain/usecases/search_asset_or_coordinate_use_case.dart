import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/uc_curitiba_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/capacitor_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/chaves_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/transformador_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/alimentador_repository.dart';
import 'package:fieldgrid_mobile/features/home/data/repositories/geocoding_repository.dart';
import 'package:fieldgrid_mobile/features/home/domain/entities/search_result_entity.dart';
import 'package:fieldgrid_mobile/features/home/helper/coordinator_parser.dart';

part 'search_asset_or_coordinate_use_case.g.dart';

@riverpod
SearchAssetOrCoordinateUseCase searchAssetOrCoordinateUseCase(
  Ref ref,
) {
  return SearchAssetOrCoordinateUseCase(
    ucRepo: ref.watch(ucCuritibaRepositoryProvider),
    capacitorRepo: ref.watch(capacitorRepositoryProvider),
    chavesRepo: ref.watch(chavesRepositoryProvider),
    transfRepo: ref.watch(transformadorRepositoryProvider),
    alimentadorRepo: ref.watch(alimentadorRepositoryProvider),
    geocodingRepo: ref.watch(geocodingRepositoryProvider),
  );
}

class SearchAssetOrCoordinateUseCase {
  final UcCuritibaRepository ucRepo;
  final CapacitorRepository capacitorRepo;
  final ChavesRepository chavesRepo;
  final TransformadorRepository transfRepo;
  final AlimentadorRepository alimentadorRepo;
  final GeocodingRepository geocodingRepo;

  SearchAssetOrCoordinateUseCase({
    required this.ucRepo,
    required this.capacitorRepo,
    required this.chavesRepo,
    required this.transfRepo,
    required this.alimentadorRepo,
    required this.geocodingRepo,
  });

  Future<SearchResultEntity> call(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty) return const SearchResultEntity.notFound();

    // 1. Coordenadas decimais diretas com vírgula (Lat, Lng)
    if (text.contains(',')) {
      try {
        final parts = text.split(',');
        final double lat = double.parse(parts[0].trim());
        final double lng = double.parse(parts[1].trim());
        final location = LatLng(lat, lng);
        return SearchResultEntity.coordinate(
          location: location,
          label: 'Coordenada: $text',
        );
      } catch (_) {}
    }

    // 2. Pesquisa em UCs
    final uc = await ucRepo.searchUcByNumber(text);
    if (uc != null) {
      return SearchResultEntity.uc(
        uc: uc,
        location: LatLng(uc.latitude, uc.longitude),
      );
    }

    // 3. Pesquisa em Capacitores
    final capacitor = await capacitorRepo.searchCapacitorById(text);
    if (capacitor != null) {
      final geometry = capacitor['geometry'];
      if (geometry != null &&
          geometry['coordinates'] is List &&
          (geometry['coordinates'] as List).length >= 2) {
        final double lng = (geometry['coordinates'][0] as num).toDouble();
        final double lat = (geometry['coordinates'][1] as num).toDouble();
        final location = LatLng(lat, lng);
        return SearchResultEntity.capacitor(
          capacitor: capacitor,
          location: location,
        );
      }
    }

    // 4. Pesquisa em Chaves
    final chave = await chavesRepo.searchChave(text);
    if (chave != null) {
      return SearchResultEntity.chave(
        chave: chave,
        location: LatLng(chave.latitude, chave.longitude),
      );
    }

    // 5. Pesquisa em Transformadores / Postes
    final transf = await transfRepo.searchTransformador(text);
    if (transf != null) {
      return SearchResultEntity.transformador(
        transformador: transf,
        location: LatLng(transf.latitude, transf.longitude),
      );
    }

    // 6. Pesquisa em Alimentadores
    final alimentador = await alimentadorRepo.searchAlimentador(text);
    if (alimentador != null) {
      return SearchResultEntity.alimentador(
        alimentador: alimentador,
        location: LatLng(alimentador.latitude, alimentador.longitude),
      );
    }

    // 7. Conversão de coordenadas DMS / UTM
    try {
      final location = CoordinatorParser.newLocation(text);
      return SearchResultEntity.coordinate(
        location: location,
        label: 'Coordenada: $text',
      );
    } catch (_) {}

    // 8. Pesquisa por Endereço (Geocoding - OpenStreetMap Nominatim)
    final geocodingResult = await geocodingRepo.searchAddress(text);
    if (geocodingResult != null) {
      return SearchResultEntity.coordinate(
        location: geocodingResult.location,
        label: geocodingResult.displayName,
      );
    }

    return const SearchResultEntity.notFound();
  }
}
