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
    showDialog(
      context: context,
      builder: (dialogContext) {
        return CurrencySearchDialog(
          currencies: currencies,
          onChanged: (currency) {
            onChanged(currency);
            Navigator.pop(dialogContext);
          },
        );
      },
    );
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

class CurrencySearchDialog extends StatefulWidget {
  final Map<String, String> currencies;
  final Function(String) onChanged;

  const CurrencySearchDialog({
    super.key,
    required this.currencies,
    required this.onChanged,
  });

  @override
  State<CurrencySearchDialog> createState() => _CurrencySearchDialogState();
}

class _CurrencySearchDialogState extends State<CurrencySearchDialog> {
  final TextEditingController searchController = TextEditingController();

  late List<MapEntry<String, String>> filteredCurrencies;

  @override
  void initState() {
    super.initState();
    filteredCurrencies = widget.currencies.entries.toList();
  }

  void filterCurrencies(String search) {
    final query = search.toLowerCase().trim();

    setState(() {
      filteredCurrencies = widget.currencies.entries.where((currency) {
        return currency.key.toLowerCase().contains(query) ||
            currency.value.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              onChanged: filterCurrencies,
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
                      widget.onChanged(currency.key);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
