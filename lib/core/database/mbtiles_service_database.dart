import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'asset_database_copier.dart';

part 'mbtiles_service_database.g.dart';

abstract class IMbtilesDatabase {
  Future<String?> getMbtilesFilePath();
}

class MbtilesDatabase implements IMbtilesDatabase {
  String? _mbtilesPath;

  @override
  Future<String?> getMbtilesFilePath() async {
    if (_mbtilesPath != null && await File(_mbtilesPath!).exists()) {
      return _mbtilesPath;
    }

    try {
      final Directory dir = await getApplicationDocumentsDirectory();
      final String path = join(dir.path, 'geofield_assets.mbtiles');
      final File mbtilesFile = File(path);

      await AssetDatabaseCopier.copyAssetInChunks(
        assetPath: 'assets/geofield_assets.mbtiles',
        destinationFile: mbtilesFile,
      );

      _mbtilesPath = path;
      return _mbtilesPath;
    } catch (e) {
      debugPrint('[MBTiles] Erro ao carregar arquivo MBTiles local: $e');
      return null;
    }
  }
}

@riverpod
IMbtilesDatabase mbtilesDatabase(MbtilesDatabaseRef ref) {
  return MbtilesDatabase();
}
