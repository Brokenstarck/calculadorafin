import 'dart:convert';

import 'package:http/http.dart' as http;

class CurrencyData {
  final Map<String, String> monedas;
  final Map<String, double> tasas;
  final String fecha;

  CurrencyData({
    required this.monedas,
    required this.tasas,
    required this.fecha,
  });
}

class CurrencyService {
  static const String baseUrl = 'https://api.frankfurter.dev/v2';

  Future<CurrencyData> obtenerDatos() async {
    // Descargar catálogo de monedas
    final respuestaMonedas = await http.get(Uri.parse('$baseUrl/currencies'));

    if (respuestaMonedas.statusCode != 200) {
      throw Exception('Error al descargar las monedas');
    }

    final List datosMonedas = jsonDecode(respuestaMonedas.body);

    Map<String, String> monedas = {};

    for (var moneda in datosMonedas) {
      monedas[moneda['iso_code']] = moneda['name'];
    }

    // Descargar tipos de cambio
    final respuestaTasas = await http.get(Uri.parse('$baseUrl/rates?base=EUR'));

    if (respuestaTasas.statusCode != 200) {
      throw Exception('Error al descargar las tasas');
    }

    final List datosTasas = jsonDecode(respuestaTasas.body);

    Map<String, double> tasas = {'EUR': 1.0};

    for (var tasa in datosTasas) {
      tasas[tasa['quote']] = (tasa['rate'] as num).toDouble();
    }

    // Fecha de publicación de los tipos de cambio
    String fecha = datosTasas[0]['date'];

    // Conservar únicamente las monedas con tasa disponible
    monedas.removeWhere((codigo, nombre) => !tasas.containsKey(codigo));

    return CurrencyData(monedas: monedas, tasas: tasas, fecha: fecha);
  }
}
