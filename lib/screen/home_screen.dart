import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';
import 'package:calculadorafin/widgets/widgets.dart';
import 'package:calculadorafin/service/leerJson.dart';
import 'package:calculadorafin/screen/screen.dart';

class HomeScreen extends StatefulWidget {
  final ThemeMode currentTheme;
  final ValueChanged<ThemeMode> onThemeChanged;

  const HomeScreen({
    super.key,
    required this.currentTheme,
    required this.onThemeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final formKey = GlobalKey<FormState>();
  final Map<String, String> formValues = {};

  final CurrencyService currencyService = CurrencyService();

  CurrencyData? currencyData;
  Map<String, String> currencies = {};

  String? monedaOrigen;
  String? monedaDestino;

  double? resultado;

  bool cargando = true;
  String? error;

  @override
  void initState() {
    super.initState();
    cargarMonedas();
  }

  // Descarga las monedas y las tasas de cambio.
  Future<void> cargarMonedas() async {
    setState(() {
      cargando = true;
      error = null;
    });

    try {
      final datos = await currencyService.obtenerDatos();

      if (!mounted) return;

      setState(() {
        currencyData = datos;
        currencies = datos.monedas;
        monedaOrigen ??= 'EUR';
        monedaDestino ??= 'USD';
        cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = 'No se han podido cargar las monedas.';
        cargando = false;
      });
    }
  }

  // Realiza la conversión.
  void convertir() {
    if (!formKey.currentState!.validate()) return;

    if (currencyData == null || monedaOrigen == null || monedaDestino == null) {
      return;
    }

    final cantidad = double.tryParse(
      formValues['cantidad']!.replaceAll(',', '.'),
    );

    if (cantidad == null || cantidad <= 0) return;

    final tasaOrigen = currencyData!.tasas[monedaOrigen];
    final tasaDestino = currencyData!.tasas[monedaDestino];

    if (tasaOrigen == null || tasaDestino == null) {
      setState(() {
        resultado = null;
        error = 'No se han encontrado las tasas de estas monedas.';
      });
      return;
    }

    setState(() {
      resultado = (cantidad / tasaOrigen) * tasaDestino;
      error = null;
    });
  }

  // Abre ajustes y recoge los cambios.
  Future<void> abrirAjustes() async {
    final ajustes = await Navigator.push<SettingsResult>(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsScreen(
          currencies: currencies,
          initialThemeMode: widget.currentTheme,
          initialOrigin: monedaOrigen,
          initialDestination: monedaDestino,
        ),
      ),
    );

    if (ajustes != null && mounted) {
      setState(() {
        monedaOrigen = ajustes.monedaOrigen;
        monedaDestino = ajustes.monedaDestino;
        resultado = null;
      });

      widget.onThemeChanged(ajustes.themeMode);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          'Conversor de monedas',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),

        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
        ),

        actions: [
          IconButton(
            onPressed: cargando || error != null ? null : abrirAjustes,
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Ajustes',
          ),
        ],
      ),

      body: SafeArea(
        child: cargando
            ? const Center(child: CircularProgressIndicator())
            : error != null && currencyData == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.cloud_off_outlined,
                        size: 48,
                        color: colorScheme.onSurfaceVariant,
                      ),

                      const SizedBox(height: 16),

                      Text(
                        error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colorScheme.onSurface),
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: cargarMonedas,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reintentar'),
                      ),
                    ],
                  ),
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(AppTheme.padding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),

                    Text(
                      'Convierte divisas',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Consulta el cambio entre diferentes monedas.',
                      style: TextStyle(
                        fontSize: 14,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Tarjeta principal de conversión.
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Cantidad',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
                              ),

                              const SizedBox(height: 12),

                              CustomTextFormField(
                                formProperty: 'cantidad',
                                formValues: formValues,
                                currencyCode: monedaOrigen,
                              ),

                              const SizedBox(height: 28),

                              Text(
                                'Moneda de origen',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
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

                              Center(
                                child: Icon(
                                  Icons.swap_vert_rounded,
                                  size: 28,
                                  color: colorScheme.primary,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Text(
                                'Moneda de destino',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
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

                              const SizedBox(height: 28),

                              ConvertButton(onPressed: convertir),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Resultado de la conversión.
                    ConversionResult(
                      resultado: resultado,
                      monedaDestino: monedaDestino,
                    ),

                    const SizedBox(height: 20),

                    // Fecha de actualización de las tasas.
                    if (currencyData != null)
                      ApiUpdateInfo(fecha: currencyData!.fecha),

                    if (error != null) ...[
                      const SizedBox(height: 12),

                      Text(
                        error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colorScheme.error),
                      ),
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}
