import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqflite/sqflite.dart';
import '../../features/home/data/models/alimentador_model.dart';
import 'asset_database_copier.dart';

part 'alimentador_service_database.g.dart';

abstract class IAlimentadorDatabase {
  Future<AlimentadorModel?> getNearestPoste(double lat, double lng);
  Future<List<AlimentadorModel>> getNearbyPostes(double lat, double lng, {double delta = 0.00012, int limit = 10});
  Future<AlimentadorModel?> searchAlimentador(String query);
  Future<List<AlimentadorModel>> getAllPostes();
  Future<List<AlimentadorModel>> getPostesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    int limit = 25000,
  });
}

class AlimentadorDatabase implements IAlimentadorDatabase {
  Database? _db;

  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, 'ps_nome_alim_categorizado_pr.db');
    File dbFile = File(path);

    await AssetDatabaseCopier.copyAssetInChunks(
      assetPath: 'assets/ps_nome_alim_categorizado_pr.db',
      destinationFile: dbFile,
    );

    return await openDatabase(path, readOnly: true);
  }

  @override
  Future<AlimentadorModel?> getNearestPoste(double lat, double lng) async {
    final list = await getNearbyPostes(lat, lng, limit: 1);
    return list.isNotEmpty ? list.first : null;
  }

  @override
  Future<List<AlimentadorModel>> getNearbyPostes(double lat, double lng, {double delta = 0.00012, int limit = 10}) async {
    try {
      final db = await database;
      final results = await db.rawQuery('''
        SELECT * FROM ps_nome_alim_categorizado_pr
        WHERE latitude BETWEEN ? AND ?
          AND longitude BETWEEN ? AND ?
        LIMIT ?
      ''', [lat - delta, lat + delta, lng - delta, lng + delta, limit]);

      return results.map((m) => AlimentadorModel.fromMap(m)).toList();
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar alimentadores próximos: $e');
      return [];
    }
  }

  @override
  Future<AlimentadorModel?> searchAlimentador(String query) async {
    final text = query.trim();
    if (text.isEmpty) return null;
    try {
      final db = await database;
      final results = await db.rawQuery('''
        SELECT * FROM ps_nome_alim_categorizado_pr
        WHERE id = ? OR cod = ? OR tipo_ponto = ? OR nome_alimentador LIKE ?
        LIMIT 1
      ''', [text, text, text, '%$text%']);

      if (results.isNotEmpty) {
        return AlimentadorModel.fromMap(results.first);
      }
      return null;
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar alimentador por query: $e');
      return null;
    }
  }

  @override
  Future<List<AlimentadorModel>> getAllPostes() async {
    try {
      final db = await database;
      final results = await db.rawQuery('''
        SELECT * FROM ps_nome_alim_categorizado_pr
        WHERE tipo_ponto = 'poste'
      ''');
      return results.map((row) => AlimentadorModel.fromMap(row)).toList();
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar todos os postes no SQLite: $e');
      return [];
    }
  }

  @override
  Future<List<AlimentadorModel>> getPostesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    int limit = 25000,
  }) async {
    try {
      final db = await database;
      final double qMinLat = math.min(minLat, maxLat);
      final double qMaxLat = math.max(minLat, maxLat);
      final double qMinLng = math.min(minLng, maxLng);
      final double qMaxLng = math.max(minLng, maxLng);

      final double latDelta = (qMaxLat - qMinLat).abs();
      final double lngDelta = (qMaxLng - qMinLng).abs();
      final double bufferLat = math.max(latDelta * 0.2, 0.0005);
      final double bufferLng = math.max(lngDelta * 0.2, 0.0005);

      final results = await db.rawQuery('''
        SELECT * FROM ps_nome_alim_categorizado_pr
        WHERE tipo_ponto = 'poste'
          AND latitude BETWEEN ? AND ?
          AND longitude BETWEEN ? AND ?
        LIMIT ?
      ''', [
        qMinLat - bufferLat,
        qMaxLat + bufferLat,
        qMinLng - bufferLng,
        qMaxLng + bufferLng,
        limit,
      ]);

      return results.map((row) => AlimentadorModel.fromMap(row)).toList();
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar postes no SQLite: $e');
      return [];
    }
  }
}

@riverpod
IAlimentadorDatabase alimentadorDatabase(AlimentadorDatabaseRef ref) {
  return AlimentadorDatabase();
}
