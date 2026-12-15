import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldgrid_mobile/core/database/subestacao_service_database.dart';
import 'package:fieldgrid_mobile/features/home/data/models/subestacao_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'subestacoes_curitiba_repository.g.dart';

class SubestacaoRepository {
  final ISubestacaoDatabase _db;

  const SubestacaoRepository(this._db);

  Future<List<SubestacaoModel>> getSubestacoes() async {
    return await _db.getAllSubestacoes();
  }

  Future<List<SubestacaoModel>> getSubestacoesInBounds({
    required double minLat,
    required double maxLat,
    required double minLng,
    required double maxLng,
  }) async {
    return await _db.getSubestacoesInBounds(
      minLat: minLat,
      maxLat: maxLat,
      minLng: minLng,
      maxLng: maxLng,
    );
  }
}

@riverpod
SubestacaoRepository subestacaoRepository(Ref ref) {
  final db = ref.watch(subestacaoDatabaseProvider);
  return SubestacaoRepository(db);
}
