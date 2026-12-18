import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';
import 'package:calculadorafin/widgets/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Resultado que devolverá la pantalla de ajustes.
class SettingsResult {
  final ThemeMode themeMode;
  final String? monedaOrigen;
  final String? monedaDestino;

  SettingsResult({
    required this.themeMode,
    required this.monedaOrigen,
    required this.monedaDestino,
  });
}

class SettingsScreen extends StatefulWidget {
  final Map<String, String> currencies;
  final ThemeMode initialThemeMode;
  final String? initialOrigin;
  final String? initialDestination;

  const SettingsScreen({
    super.key,
    required this.currencies,
    required this.initialThemeMode,
    required this.initialOrigin,
    required this.initialDestination,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late ThemeMode selectedTheme;
  String? monedaOrigen;
  String? monedaDestino;

  @override
  void initState() {
    super.initState();

    selectedTheme = widget.initialThemeMode;
    monedaOrigen = widget.initialOrigin;
    monedaDestino = widget.initialDestination;
  }

  Future<void> guardarAjustes() async {
    final preferencias = await SharedPreferences.getInstance();

    // Guardamos las monedas configuradas desde Ajustes.
    await preferencias.setString('monedaOrigen', monedaOrigen ?? 'EUR');

    await preferencias.setString('monedaDestino', monedaDestino ?? 'USD');

    if (!mounted) return;

    Navigator.pop(
      context,
      SettingsResult(
        themeMode: selectedTheme,
        monedaOrigen: monedaOrigen,
        monedaDestino: monedaDestino,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ajustes',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Personaliza tu conversor',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              'Configura la apariencia y tus monedas habituales.',
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 28),

            // APARIENCIA
            Text(
              'Apariencia',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.palette_outlined,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Tema de la aplicación',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        Expanded(
                          child: _ThemeOption(
                            title: 'Claro',
                            icon: Icons.light_mode_outlined,
                            selected: selectedTheme == ThemeMode.light,
                            onTap: () {
                              setState(() {
                                selectedTheme = ThemeMode.light;
                              });
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _ThemeOption(
                            title: 'Oscuro',
                            icon: Icons.dark_mode_outlined,
                            selected: selectedTheme == ThemeMode.dark,
                            onTap: () {
                              setState(() {
                                selectedTheme = ThemeMode.dark;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // MONEDAS PREDETERMINADAS
            Text(
              'Conversión predeterminada',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Moneda de origen',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 10),

                    CurrencySelector(
                      selectedCurrency: monedaOrigen,
                      currencies: widget.currencies,
                      onChanged: (value) {
                        setState(() {
                          monedaOrigen = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Moneda de destino',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 10),

                    CurrencySelector(
                      selectedCurrency: monedaDestino,
                      currencies: widget.currencies,
                      onChanged: (value) {
                        setState(() {
                          monedaDestino = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // GUARDAR
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                onPressed: guardarAjustes,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Guardar cambios'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget privado para seleccionar el tema.
class _ThemeOption extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: selected
              ? colorScheme.primary.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? colorScheme.primary : colorScheme.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 28,
              color: selected
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? colorScheme.primary : colorScheme.onSurface,
              ),
            ),

            if (selected) ...[
              const SizedBox(height: 5),
              Icon(Icons.check_circle, color: colorScheme.primary, size: 17),
            ],
          ],
        ),
      ),
    );
  }
}
