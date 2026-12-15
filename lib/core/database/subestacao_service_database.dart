import 'dart:io';
import 'package:path/path.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqflite/sqflite.dart';
import '../../features/home/data/models/subestacao_model.dart';
import 'asset_database_copier.dart';

part 'subestacao_service_database.g.dart';

abstract class ISubestacaoDatabase {
  Future<List<SubestacaoModel>> getAllSubestacoes();
  Future<List<SubestacaoModel>> getSubestacoesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
  });
}

class SubestacaoDatabase implements ISubestacaoDatabase {
  Database? _db;

  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'subestacao_pr.db');
    final File dbFile = File(path);

    await AssetDatabaseCopier.copyAssetInChunks(
      assetPath: 'assets/subestacao_pr.db',
      destinationFile: dbFile,
    );

    return await openDatabase(path, readOnly: true);
  }

  @override
  Future<List<SubestacaoModel>> getAllSubestacoes() async {
    final db = await database;
    final maps = await db.query('subestacao_pr');
    return maps.map((map) => SubestacaoModel.fromMap(map)).toList();
  }

  @override
  Future<List<SubestacaoModel>> getSubestacoesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
  }) async {
    final db = await database;
    final maps = await db.query(
      'subestacao_pr',
      where: 'latitude BETWEEN ? AND ? AND longitude BETWEEN ? AND ?',
      whereArgs: [minLat, maxLat, minLng, maxLng],
    );
    return maps.map((map) => SubestacaoModel.fromMap(map)).toList();
  }
}

@riverpod
ISubestacaoDatabase subestacaoDatabase(SubestacaoDatabaseRef ref) {
  return SubestacaoDatabase();
}
