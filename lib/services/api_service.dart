import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/reporte.dart';
import '../models/garrafon_stats.dart';
import '../utils/api_config.dart';

class ApiService {
  static const String _baseUrl = ApiConfig.baseUrl;

  static Future<List<Reporte>> getPendingReports() async {
    final response = await http.get(Uri.parse('$_baseUrl/reportes/pendientes'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Reporte.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar reportes pendientes');
    }
  }

  static Future<List<Reporte>> getCompletedReports() async {
    final response = await http.get(Uri.parse('$_baseUrl/reportes/completados'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Reporte.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar historial de reportes');
    }
  }

  static Future<List<GarrafonStats>> getGarrafonesStats() async {
    final response = await http.get(Uri.parse('$_baseUrl/racks/edificios/garrafones'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => GarrafonStats.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar estadísticas de garrafones');
    }
  }

  static Future<bool> markReportAsCompleted(int idReporte) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/reportes/estado'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'id': idReporte, 'nuevoEstado': 'Atendido'}),
    );
    return response.statusCode == 200;
  }

  static Future<bool> deleteReport(int idReporte) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/api/reportes/eliminar/$idReporte'),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode == 200;
  }

  static Future<bool> loginUser(String usuario, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/users/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nombre_usuario': usuario,
        'password': password,
      }),
    );
    return response.statusCode == 200;
  }
}