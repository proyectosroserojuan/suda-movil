
import 'dart:convert';
import 'package:http/http.dart' as http;

class CitasService {
  static const String _baseUrl =
      'https://suda-api.suda-movil-api.workers.dev';

  static Future<List<Map<String, dynamic>>> obtenerCitas({
    required String token,
    String buscar = '',
    String fecha = '',
    String estado = '',
  }) async {
    try {
      final parametros = <String, String>{};

      if (buscar.trim().isNotEmpty) {
        parametros['buscar'] = buscar.trim();
      }

      if (fecha.isNotEmpty) {
        parametros['fecha'] = fecha;
      }

      if (estado.isNotEmpty) {
        parametros['estado'] = estado;
      }

      final uri = Uri.parse('$_baseUrl/api/citas').replace(
        queryParameters: parametros.isEmpty ? null : parametros,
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
          (data['citas'] as List).map(
            (cita) => Map<String, dynamic>.from(cita),
          ),
        );
      }

      throw Exception(
        data['error'] ?? 'No se pudieron obtener las citas',
      );
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('No fue posible conectar con el servidor.');
    }
  }
}
