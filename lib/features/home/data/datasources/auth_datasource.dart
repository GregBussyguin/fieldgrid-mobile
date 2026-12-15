import 'package:dio/dio.dart';
import 'package:fieldgrid_mobile/core/network/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_datasource.g.dart';

@riverpod
AuthDataSource authDataSource(AuthDataSourceRef ref) {
  final dio = ref.watch(dioClientProvider);
  return AuthDataSource(dio);
}

class AuthDataSource {
  final Dio dio;
  AuthDataSource(this.dio);

  Future<Map<String, dynamic>> fetchUserSession({
    required String user,
    required String password,
  }) async {
    // Autenticação mockada / esboço para portfólio público (não depende de VPN/rede corporativa)
    await Future<void>.delayed(const Duration(milliseconds: 600));

    if (password.isNotEmpty && user.isNotEmpty) {
      return {
        'name': user.toUpperCase(),
        'roles': 'FIELD_ENGINEER',
        'permissions': 'ALL_GRID_ACCESS',
        'functionalities': 'GIS_VIEW,TELEMETRY_INSPECT,ROUTE_DISPATCH',
        'userKey': 'USR-${user.hashCode.abs()}',
        'accessToken': 'mock_fieldgrid_jwt_${DateTime.now().millisecondsSinceEpoch}',
        'authorization': 'Bearer mock_fieldgrid_jwt_${DateTime.now().millisecondsSinceEpoch}',
      };
    }

    throw Exception('Credenciais inválidas. Informe usuário e senha.');
  }
}
