import 'dart:developer' as dev;
import 'package:fieldgrid_mobile/core/storage/storage_service.dart';
import 'package:fieldgrid_mobile/features/home/data/datasources/auth_datasource.dart';
import 'package:fieldgrid_mobile/features/home/data/models/user_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_viewmodel.g.dart';

@riverpod
class LoginViewModel extends _$LoginViewModel {
  @override
  FutureOr<UserModel?> build() {
    return null;
  }

  Future<void> login({
    required String username,
    required String password,
  }) async {
    dev.log('Iniciando tentativa de login (User: $username)', name: 'AUTH');
    state = const AsyncValue.loading();

    state = await AsyncValue.guard<UserModel?>(() async {
      final dataSource = ref.read(authDataSourceProvider);
      final storageService = ref.read(storageServiceProvider);

      final responseMap = await dataSource.fetchUserSession(
        user: username,
        password: password,
      );
      dev.log('Resposta do servidor recebida: $responseMap', name: 'AUTH');

      final token =
          responseMap['authorization'] as String? ??
          responseMap['token'] as String? ??
          responseMap['access_token'] as String?;

      if (token != null && token.isNotEmpty) {
        await storageService.saveToken(token);
        dev.log(
          'Token salvo com sucesso no armazenamento seguro!',
          name: 'AUTH',
        );
      } else {
        dev.log('Token não encontrado no mapa de resposta.', name: 'AUTH');
      }

      final userModel = UserModel.fromJson(responseMap);
      dev.log('Usuário carregado com sucesso: ${userModel.name}', name: 'AUTH');

      return userModel;
    });

    if (state.hasError) {
      dev.log(
        'Falha na autenticação: ${state.error}',
        name: 'AUTH',
        error: state.error,
      );
    }
  }
}
