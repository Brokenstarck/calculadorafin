import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';
import 'package:calculadorafin/widgets/widgets.dart';
import 'package:calculadorafin/service/leerJson.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final Map<String, String> formValues = {};

  // Servicio de monedas.
  final CurrencyService currencyService = CurrencyService();

  // Datos descargados de la API.
  CurrencyData? currencyData;

  // Mapa de monedas.
  Map<String, String> currencies = {};

  // Monedas seleccionadas.
  String? monedaOrigen;
  String? monedaDestino;

  // Resultado de la conversión.
  double? resultado;

  // Estado de carga.
  bool cargando = true;
  String? error;

  @override
  void initState() {
    super.initState();
    cargarMonedas();
  }

  // Descargamos las monedas y sus tasas.
  Future<void> cargarMonedas() async {
    try {
      final datos = await currencyService.obtenerDatos();

      if (!mounted) return;

      setState(() {
        currencyData = datos;
        currencies = datos.monedas;

        monedaOrigen = 'EUR';
        monedaDestino = 'USD';

        cargando = false;
        error = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = e.toString();
        cargando = false;
      });
    }
  }

  // Realizamos la conversión.
  void convertir() {
    // Validamos el formulario.
    if (!formKey.currentState!.validate()) return;

    // Recuperamos la cantidad.
    final cantidad = double.parse(formValues['cantidad']!.replaceAll(',', '.'));

    // Comprobamos los datos necesarios.
    if (currencyData == null || monedaOrigen == null || monedaDestino == null) {
      return;
    }

    // Recuperamos las tasas de cambio.
    final tasaOrigen = currencyData!.tasas[monedaOrigen];
    final tasaDestino = currencyData!.tasas[monedaDestino];

    if (tasaOrigen == null || tasaDestino == null) return;

    // Calculamos la conversión.
    final conversion = (cantidad / tasaOrigen) * tasaDestino;

    // Actualizamos el resultado.
    setState(() {
      resultado = conversion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de monedas'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(AppTheme.padding),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Conversor de divisas',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.colorTexto,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Convierte monedas de forma sencilla.',
                style: TextStyle(color: AppTheme.colorTextoSecundario),
              ),

              const SizedBox(height: 30),

              const Text(
                'Cantidad',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Form(
                key: formKey,
                child: CustomTextFormField(
                  formProperty: 'cantidad',
                  formValues: formValues,
                  icon: Icons.attach_money,
                ),
              ),

              const SizedBox(height: 25),

              if (cargando)
                const Center(child: CircularProgressIndicator())
              else if (error != null)
                Column(
                  children: [
                    Text('Error al cargar monedas: $error'),
                    ElevatedButton(
                      onPressed: cargarMonedas,
                      child: const Text('Reintentar'),
                    ),
                  ],
                )
              else ...[
                const Text(
                  'Moneda de origen',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                CurrencySelector(
                  selectedCurrency: monedaOrigen,
                  currencies: currencies,
                  onChanged: (value) {
                    setState(() {
                      monedaOrigen = value;
                      resultado = null;
                    });
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  'Moneda de destino',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                CurrencySelector(
                  selectedCurrency: monedaDestino,
                  currencies: currencies,
                  onChanged: (value) {
                    setState(() {
                      monedaDestino = value;
                      resultado = null;
                    });
                  },
                ),

                const SizedBox(height: 25),

                ApiUpdateInfo(fecha: currencyData!.fecha),

                const SizedBox(height: 20),
                ConvertButton(onPressed: convertir),

                const SizedBox(height: 25),

                ConversionResult(
                  resultado: resultado,
                  monedaDestino: monedaDestino,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
