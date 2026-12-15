import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import 'package:fieldgrid_mobile/core/database/asset_database_copier.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';

class UcMarkerPoint {
  final double lat;
  final double lng;
  final int totalUcs;
  final bool isBuilding;

  const UcMarkerPoint({
    required this.lat,
    required this.lng,
    required this.totalUcs,
    required this.isBuilding,
  });
}

class UcCuritibaDatasource {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;

    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, "uc_curitiba.db");
    File dbFile = File(path);

    await AssetDatabaseCopier.copyAssetInChunks(
      assetPath: "assets/uc_curitiba.db",
      destinationFile: dbFile,
    );

    _db = await openDatabase(path, readOnly: true);
    return _db!;
  }

  Future<UcCuritibaModel?> fetchUcByNumber(String query) async {
    try {
      final db = await database;
      final results = await db.rawQuery(
        '''
        SELECT * 
        FROM uc_curitiba 
        WHERE isn_uc = ? OR cod_local = ?
        LIMIT 1
      ''',
        [query, query],
      );

      if (results.isNotEmpty) {
        return UcCuritibaModel.fromMap(results.first);
      }
      return null;
    } catch (e) {
      debugPrint("[SQLite] Erro ao buscar UC por número: $e");
      return null;
    }
  }

  Future<List<UcCuritibaModel>> fetchUcsAtCoordinate(
    double lat,
    double lng, {
    double delta = 0.00008,
  }) async {
    try {
      final db = await database;
      final results = await db.rawQuery(
        '''
        SELECT * 
        FROM uc_curitiba 
        WHERE latitude BETWEEN ? AND ?
          AND longitude BETWEEN ? AND ?
        ORDER BY isn_uc ASC
      ''',
        [
          lat - delta,
          lat + delta,
          lng - delta,
          lng + delta,
        ],
      );

      return await Isolate.run(() => results.map((row) => UcCuritibaModel.fromMap(row)).toList());
    } catch (e) {
      debugPrint("[SQLite] Erro ao buscar UCs na coordenada: $e");
      return [];
    }
  }

  Future<List<UcMarkerPoint>> getAllMarkerPoints() async {
    try {
      final db = await database;
      final results = await db.rawQuery('''
        SELECT min(isn_uc) as isn_uc, latitude, longitude, count(*) as total_ucs
        FROM uc_curitiba
        GROUP BY latitude, longitude
      ''');

      return await Isolate.run(() {
        return results.map((row) {
          final double lat = (row['latitude'] as num).toDouble();
          final double lng = (row['longitude'] as num).toDouble();
          final int totalUcs = (row['total_ucs'] as num?)?.toInt() ?? 1;

          return UcMarkerPoint(
            lat: lat,
            lng: lng,
            totalUcs: totalUcs,
            isBuilding: totalUcs > 1,
          );
        }).toList();
      });
    } catch (e) {
      debugPrint("[SQLite] Erro ao buscar todos os pontos de UCs: $e");
      return [];
    }
  }

  Future<List<UcMarkerPoint>> getVisibleMarkerPoints({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
    required double zoom,
  }) async {
    try {
      final db = await database;

      final double queryMinLat = math.min(minLat, maxLat);
      final double queryMaxLat = math.max(minLat, maxLat);
      final double queryMinLng = math.min(minLng, maxLng);
      final double queryMaxLng = math.max(minLng, maxLng);

      final double latDelta = (queryMaxLat - queryMinLat).abs();
      final double lngDelta = (queryMaxLng - queryMinLng).abs();

      final double bufferLat = latDelta * 0.2;
      final double bufferLng = lngDelta * 0.2;

      final results = await db.rawQuery('''
        SELECT min(isn_uc) as isn_uc, latitude, longitude, count(*) as total_ucs
        FROM uc_curitiba
        WHERE latitude BETWEEN ? AND ?
          AND longitude BETWEEN ? AND ?
        GROUP BY latitude, longitude
        LIMIT 25000
      ''', [
        queryMinLat - bufferLat,
        queryMaxLat + bufferLat,
        queryMinLng - bufferLng,
        queryMaxLng + bufferLng
      ]);

      debugPrint(
        "[SQLite] Zoom ${zoom.toStringAsFixed(1)}: Exibindo ${results.length} marcadores de UCs!",
      );

      return await Isolate.run(() {
        return results.map((row) {
          final double lat = (row['latitude'] as num).toDouble();
          final double lng = (row['longitude'] as num).toDouble();
          final int totalUcs = (row['total_ucs'] as num?)?.toInt() ?? 1;

          return UcMarkerPoint(
            lat: lat,
            lng: lng,
            totalUcs: totalUcs,
            isBuilding: totalUcs > 1,
          );
        }).toList();
      });
    } catch (e) {
      debugPrint("[SQLite] Erro ao buscar pontos de UCs: $e");
      return [];
    }
  }
}
