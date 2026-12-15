import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Utilitário para cópia eficiente de arquivos de assets pesados (SQLite, MBTiles)
/// utilizando gravação por blocos (chunks) para evitar picos de memória RAM (OOM).
class AssetDatabaseCopier {
  /// Copia um asset para o destino em blocos (chunks) de 1 MB.
  /// 
  /// Se [overwrite] for true, regrava o arquivo mesmo que ele já exista.
  static Future<bool> copyAssetInChunks({
    required String assetPath,
    required File destinationFile,
    bool overwrite = false,
    int chunkSize = 1024 * 1024, // 1 MB
  }) async {
    try {
      final ByteData byteData = await rootBundle.load(assetPath);
      final int totalBytes = byteData.lengthInBytes;

      if (!overwrite && await destinationFile.exists()) {
        final length = await destinationFile.length();
        if (length == totalBytes) {
          return false; // Arquivo já existe e coincide com o tamanho do asset
        }
      }

      debugPrint('[AssetCopier] Atualizando/Copiando asset ($totalBytes bytes): $assetPath -> ${destinationFile.path}');

      // Garante que o diretório pai existe
      await destinationFile.parent.create(recursive: true);
      final IOSink sink = destinationFile.openWrite();

      for (int offset = 0; offset < totalBytes; offset += chunkSize) {
        final int length = (offset + chunkSize < totalBytes)
            ? chunkSize
            : (totalBytes - offset);

        final List<int> chunk = byteData.buffer.asUint8List(
          byteData.offsetInBytes + offset,
          length,
        );

        sink.add(chunk);
      }

      await sink.flush();
      await sink.close();

      debugPrint('[AssetCopier] Cópia concluída com sucesso ($totalBytes bytes)!');
      return true;
    } catch (e) {
      debugPrint('[AssetCopier] Erro ao copiar asset em chunks ($assetPath): $e');
      rethrow;
    }
  }
}
