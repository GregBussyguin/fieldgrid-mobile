import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqflite/sqflite.dart';
import '../../features/home/data/models/transformador_model.dart';
import 'asset_database_copier.dart';

part 'transformador_service_database.g.dart';

abstract class ITransformadorDatabase {
  Future<List<TransformadorModel>> getAllTransformadores();
  Future<List<TransformadorModel>> getTransformadoresInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    int limit = 500,
  });
  Future<TransformadorModel?> searchTransformador(String query);
}

class TransformadorDatabase implements ITransformadorDatabase {
  Database? _db;

  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, 'postos_pr_categorizado.db');
    File dbFile = File(path);

    await AssetDatabaseCopier.copyAssetInChunks(
      assetPath: 'assets/postos_pr_categorizado.db',
      destinationFile: dbFile,
    );

    return await openDatabase(path, readOnly: true);
  }

  @override
  Future<List<TransformadorModel>> getAllTransformadores() async {
    try {
      final db = await database;
      final maps = await db.query('transformadores_pr_categorizado');
      return maps.map((map) => TransformadorModel.fromMap(map)).toList();
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar todos os transformadores: $e');
      return [];
    }
  }

  @override
  Future<List<TransformadorModel>> getTransformadoresInBounds({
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
        'transformadores_pr_categorizado',
        where: 'latitude BETWEEN ? AND ? AND longitude BETWEEN ? AND ?',
        whereArgs: [
          qMinLat - bufferLat,
          qMaxLat + bufferLat,
          qMinLng - bufferLng,
          qMaxLng + bufferLng,
        ],
        limit: limit,
      );
      return maps.map((map) => TransformadorModel.fromMap(map)).toList();
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar transformadores em bounds: $e');
      return [];
    }
  }

  @override
  Future<TransformadorModel?> searchTransformador(String query) async {
    final text = query.trim();
    if (text.isEmpty) return null;
    try {
      final db = await database;
      final results = await db.rawQuery('''
        SELECT * FROM transformadores_pr_categorizado
        WHERE id = ? OR cod = ? OR transformador = ? OR nome LIKE ?
        LIMIT 1
      ''', [text, text, text, '%$text%']);

      if (results.isNotEmpty) {
        return TransformadorModel.fromMap(results.first);
      }
      return null;
    } catch (e) {
      debugPrint('[SQLite] Erro ao buscar transformador por query: $e');
      return null;
    }
  }
}

@riverpod
ITransformadorDatabase transformadorDatabase(TransformadorDatabaseRef ref) {
  return TransformadorDatabase();
}
