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
    try {
      final response = await dio.post(
        '/security/login/',
        data: {'user': user, 'password': password},
      );
      return response.data;
    } on DioException catch (e) {
      String errorMsg = 'Falha de conexão com o servidor.';

      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          errorMsg = 'Tempo limite de conexão excedido. Verifique sua rede.';
          break;
        case DioExceptionType.sendTimeout:
          errorMsg = 'Tempo limite no envio dos dados.';
          break;
        case DioExceptionType.receiveTimeout:
          errorMsg = 'O servidor demorou muito para responder.';
          break;
        case DioExceptionType.badResponse:
          final serverMessage =
              e.response?.data?['message'] ?? e.response?.data?['error'];
          errorMsg =
              serverMessage ?? 'Erro no servidor (${e.response?.statusCode}).';
          break;
        case DioExceptionType.connectionError:
        case DioExceptionType.unknown:
          if (e.error.toString().contains('SocketException')) {
            errorMsg =
                'Não foi possível localizar o servidor. Verifique a VPN/Conexão.';
          } else {
            errorMsg = 'Falha de rede ou certificado: ${e.message}';
          }
          break;
        default:
          errorMsg = 'Erro inesperado na conexão.';
      }

      throw Exception(errorMsg);
    } catch (e) {
      throw Exception('Ocorreu um erro inesperado: $e');
    }
  }
}
