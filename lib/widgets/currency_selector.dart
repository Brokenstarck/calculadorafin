import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';

class CurrencySelector extends StatelessWidget {
  final String? selectedCurrency;
  final Map<String, String> currencies;
  final Function(String) onChanged;

  const CurrencySelector({
    super.key,
    required this.selectedCurrency,
    required this.currencies,
    required this.onChanged,
  });

  void showCurrencyDialog(BuildContext context) {
    final TextEditingController searchController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            // Filtrar monedas
            final filteredCurrencies = currencies.entries.where((currency) {
              final search = searchController.text.toLowerCase();

              return currency.key.toLowerCase().contains(search) ||
                  currency.value.toLowerCase().contains(search);
            }).toList();

            return AlertDialog(
              title: const Text('Seleccionar moneda'),

              content: SizedBox(
                width: double.maxFinite,
                height: 400,

                child: Column(
                  children: [
                    TextField(
                      controller: searchController,
                      decoration: const InputDecoration(
                        hintText: 'Buscar moneda...',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        setDialogState(() {});
                      },
                    ),

                    const SizedBox(height: 15),

                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredCurrencies.length,
                        itemBuilder: (context, index) {
                          final currency = filteredCurrencies[index];

                          return ListTile(
                            title: Text(currency.key),
                            subtitle: Text(currency.value),

                            onTap: () {
                              onChanged(currency.key);
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).then((_) => searchController.dispose());
  }

  @override
  Widget build(BuildContext context) {
    final currencyName = selectedCurrency == null
        ? 'Seleccionar moneda'
        : '$selectedCurrency - ${currencies[selectedCurrency] ?? ''}';

    return InkWell(
      onTap: () => showCurrencyDialog(context),

      child: InputDecorator(
        decoration: const InputDecoration(
          suffixIcon: Icon(Icons.arrow_drop_down),
          border: OutlineInputBorder(),
        ),

        child: Text(
          currencyName,
          style: const TextStyle(color: AppTheme.colorTexto),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
