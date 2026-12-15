import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/chave_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/transformador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/alimentador_model.dart';

part 'search_result_entity.freezed.dart';

@freezed
sealed class SearchResultEntity with _$SearchResultEntity {
  const factory SearchResultEntity.coordinate({
    required LatLng location,
    required String label,
  }) = SearchResultCoordinate;

  const factory SearchResultEntity.uc({
    required UcCuritibaModel uc,
    required LatLng location,
  }) = SearchResultUc;

  const factory SearchResultEntity.capacitor({
    required Map<String, dynamic> capacitor,
    required LatLng location,
  }) = SearchResultCapacitor;

  const factory SearchResultEntity.chave({
    required ChaveModel chave,
    required LatLng location,
  }) = SearchResultChave;

  const factory SearchResultEntity.transformador({
    required TransformadorModel transformador,
    required LatLng location,
  }) = SearchResultTransformador;

  const factory SearchResultEntity.alimentador({
    required AlimentadorModel alimentador,
    required LatLng location,
  }) = SearchResultAlimentador;

  const factory SearchResultEntity.notFound() = SearchResultNotFound;
}
