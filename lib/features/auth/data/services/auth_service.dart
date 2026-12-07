
import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String _baseUrl =
      'https://suda-api.suda-movil-api.workers.dev';

  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/auth/login'),
            headers: {
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'username': username,
              'password': password,
            }),
          )
          .timeout(const Duration(seconds: 20));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['ok'] == true) {
        return {
          'token': data['token'],
          'user': Map<String, dynamic>.from(data['user']),
        };
      }

      throw Exception(
        data['error'] ?? 'No se pudo iniciar sesión',
      );
    } catch (e) {
      if (e is Exception) rethrow;

      throw Exception(
        'No fue posible conectar con el servidor.',
      );
    }
  }
}
