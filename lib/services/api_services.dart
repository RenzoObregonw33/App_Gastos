import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:proyectoai/models/gasto_model.dart';

class ApiServices {
  static const String baseurl = 'http://192.168.18.4:8000';

  //Get gastos
  static Future<List<Gasto>> obtenerGastos() async {
    final response = await http.get(Uri.parse('$baseurl/gastos'));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Gasto.fromMap(e)).toList();
    } else {
      throw Exception('Error al obtener gastos');
    }
  }

  // 🔹 POST gasto
  static Future<void> crearGasto(Gasto gasto) async {
    final response = await http.post(
      Uri.parse('$baseurl/gastos'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "descripcion": gasto.descripcion,
        "monto": gasto.monto,
        "fecha": gasto.fecha.toIso8601String(),
        "categoria": gasto.categoria,
        "moneda": gasto.moneda,
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception('Error al crear gasto');
    }
  }

  // 🔹 DELETE gasto
  static Future<void> eliminarGasto(int id) async {
    final response = await http.delete(Uri.parse('$baseurl/gastos/$id'));

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception('Error al eliminar gasto');
    }
  }

  // 🔹 PUT actualizar gasto
  static Future<void> actualizarGasto(Gasto gasto) async {
    final response = await http.put(
      Uri.parse('$baseurl/gastos/${gasto.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "descripcion": gasto.descripcion,
        "monto": gasto.monto,
        "fecha": gasto.fecha.toIso8601String(),
        "categoria": gasto.categoria,
        "moneda": gasto.moneda,
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception('Error al actualizar gasto');
    }
  }
}
