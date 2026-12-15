import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/core/database/chaves_service_database.dart';
import 'package:fieldgrid_mobile/features/home/data/models/chave_model.dart';

class ChavesRepository {
  final IChavesDatabase _db;

  const ChavesRepository(this._db);

  Future<List<ChaveModel>> getAllChaves() async {
    return await _db.getAllChaves();
  }

  Future<List<ChaveModel>> getChavesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
  }) async {
    return await _db.getChavesInBounds(
      minLat: minLat,
      maxLat: maxLat,
      minLng: minLng,
      maxLng: maxLng,
    );
  }

  Future<ChaveModel?> searchChave(String query) async {
    return await _db.searchChave(query);
  }
}

final chavesRepositoryProvider = Provider<ChavesRepository>((ref) {
  final db = ref.watch(chavesDatabaseProvider);
  return ChavesRepository(db);
});
