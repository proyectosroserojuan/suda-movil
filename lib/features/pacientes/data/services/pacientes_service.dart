
import 'dart:convert';
import 'package:http/http.dart' as http;

class PacientesService {
  static const String _baseUrl =
      'https://suda-api.suda-movil-api.workers.dev';

  static Future<List<Map<String, dynamic>>> obtenerPacientes({
    required String token,
    String buscar = '',
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/pacientes').replace(
        queryParameters: buscar.trim().isEmpty
            ? null
            : {'buscar': buscar.trim()},
      );

      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 20));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['ok'] == true) {
        return List<Map<String, dynamic>>.from(
          (data['pacientes'] as List).map(
            (paciente) => Map<String, dynamic>.from(paciente),
          ),
        );
      }

      throw Exception(
        data['error'] ?? 'No se pudieron obtener los pacientes',
      );
    } catch (e) {
      if (e is Exception) rethrow;

      throw Exception('No fue posible conectar con el servidor.');
    }
  }
}
