import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqflite/sqflite.dart';
import '../../features/home/data/models/chave_model.dart';
import 'asset_database_copier.dart';

part 'chaves_service_database.g.dart';

abstract class IChavesDatabase {
  Future<List<ChaveModel>> getAllChaves();
  Future<List<ChaveModel>> getChavesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    int limit = 500,
  });
  Future<ChaveModel?> searchChave(String query);
}

class ChavesDatabase implements IChavesDatabase {
  Database? _db;

  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, 'chaves_pr_categorizado.db');
    File dbFile = File(path);

    await AssetDatabaseCopier.copyAssetInChunks(
      assetPath: 'assets/chaves_pr_categorizado.db',
      destinationFile: dbFile,
    );

    return await openDatabase(path, readOnly: true);
  }

  @override
  Future<List<ChaveModel>> getAllChaves() async {
    try {
      final db = await database;
      final maps = await db.query('chaves_pr_categorizado');
      return maps.map((map) => ChaveModel.fromMap(map)).toList();
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar todas as chaves: $e');
      return [];
    }
  }

  @override
  Future<List<ChaveModel>> getChavesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    int limit = 1000,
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

      final maps = await db.query(
        'chaves_pr_categorizado',
        where: 'latitude BETWEEN ? AND ? AND longitude BETWEEN ? AND ?',
        whereArgs: [
          qMinLat - bufferLat,
          qMaxLat + bufferLat,
          qMinLng - bufferLng,
          qMaxLng + bufferLng,
        ],
        limit: limit,
      );
      return maps.map((map) => ChaveModel.fromMap(map)).toList();
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar chaves em bounds: $e');
      return [];
    }
  }

  @override
  Future<ChaveModel?> searchChave(String query) async {
    final text = query.trim();
    if (text.isEmpty) return null;
    try {
      final db = await database;
      final results = await db.rawQuery('''
        SELECT * FROM chaves_pr_categorizado
        WHERE id = ? OR cod = ? OR chave = ? OR nome LIKE ?
        LIMIT 1
      ''', [text, text, text, '%$text%']);

      if (results.isNotEmpty) {
        return ChaveModel.fromMap(results.first);
      }
      return null;
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar chave por query: $e');
      return null;
    }
  }
}

@riverpod
IChavesDatabase chavesDatabase(ChavesDatabaseRef ref) {
  return ChavesDatabase();
}
