import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/core/database/alimentador_service_database.dart';
import 'package:fieldgrid_mobile/features/home/data/models/alimentador_model.dart';

class AlimentadorRepository {
  final IAlimentadorDatabase _db;

  const AlimentadorRepository(this._db);

  Future<AlimentadorModel?> searchAlimentador(String query) async {
    return await _db.searchAlimentador(query);
  }

  Future<AlimentadorModel?> getNearestPoste(double lat, double lng) async {
    return await _db.getNearestPoste(lat, lng);
  }

  Future<List<AlimentadorModel>> getNearbyPostes(double lat, double lng, {double delta = 0.00012, int limit = 10}) async {
    return await _db.getNearbyPostes(lat, lng, delta: delta, limit: limit);
  }

  Future<List<AlimentadorModel>> getAllPostes() async {
    return await _db.getAllPostes();
  }

  Future<List<AlimentadorModel>> getPostesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
  }) async {
    return await _db.getPostesInBounds(
      minLat: minLat,
      maxLat: maxLat,
      minLng: minLng,
      maxLng: maxLng,
    );
  }
}

final alimentadorRepositoryProvider = Provider<AlimentadorRepository>((ref) {
  final db = ref.watch(alimentadorDatabaseProvider);
  return AlimentadorRepository(db);
});
