import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:calculadorafin/models/modelo.dart';

class CurrencyService {
  Future<ExchangeRate> getExchangeRate(String base, String quote) async {
    final url = Uri.https('api.frankfurter.dev', '/v2/rate/$base/$quote');
    final response = await http.get(url);

    // Comprobamos que la respuesta sea correcta.
    if (response.statusCode == 200) {
      // Convertimos el JSON en un Map de Dart.
      final Map<String, dynamic> jsonData = jsonDecode(response.body);

      // Creamos y devolvemos nuestro objeto.
      return ExchangeRate.fromJson(jsonData);
    } else {
      throw Exception('Error al obtener los datos');
    }
  }
}
