import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fieldgrid_mobile/features/home/data/datasources/uc_curitiba_datasource.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';

part 'uc_curitiba_repository.g.dart';

class UcCuritibaRepository {
  final _datasource = UcCuritibaDatasource();

  Future<List<UcMarkerPoint>> getAllMarkerPoints() async {
    return await _datasource.getAllMarkerPoints();
  }

  Future<List<UcMarkerPoint>> getMarkerPointsInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    required double zoom,
  }) async {
    return await _datasource.getVisibleMarkerPoints(
      minLat: minLat,
      maxLat: maxLat,
      minLng: minLng,
      maxLng: maxLng,
      zoom: zoom,
    );
  }

  Future<UcCuritibaModel?> searchUcByNumber(String query) async {
    return await _datasource.fetchUcByNumber(query);
  }

  Future<List<UcCuritibaModel>> getUcsAtCoordinate(
    double lat,
    double lng, {
    double delta = 0.00008,
  }) async {
    return await _datasource.fetchUcsAtCoordinate(lat, lng, delta: delta);
  }
}

@riverpod
UcCuritibaRepository ucCuritibaRepository(Ref ref) {
  return UcCuritibaRepository();
}
