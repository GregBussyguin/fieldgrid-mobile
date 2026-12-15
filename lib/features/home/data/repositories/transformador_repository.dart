import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/core/database/transformador_service_database.dart';
import 'package:fieldgrid_mobile/features/home/data/models/transformador_model.dart';

class TransformadorRepository {
  final ITransformadorDatabase _db;

  const TransformadorRepository(this._db);

  Future<List<TransformadorModel>> getAllTransformadores() async {
    return await _db.getAllTransformadores();
  }

  Future<List<TransformadorModel>> getTransformadoresInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
  }) async {
    return await _db.getTransformadoresInBounds(
      minLat: minLat,
      maxLat: maxLat,
      minLng: minLng,
      maxLng: maxLng,
    );
  }

  Future<TransformadorModel?> searchTransformador(String query) async {
    return await _db.searchTransformador(query);
  }
}

final transformadorRepositoryProvider = Provider<TransformadorRepository>((ref) {
  final db = ref.watch(transformadorDatabaseProvider);
  return TransformadorRepository(db);
});
