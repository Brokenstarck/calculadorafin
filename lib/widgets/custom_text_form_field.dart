import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';

import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';

class CustomTextFormField extends StatelessWidget {
  final IconData? suffixIcon;
  final IconData? icon;

  final String formProperty;
  final Map<String, String> formValues;
  final String? currencyCode;

  const CustomTextFormField({
    super.key,
    this.suffixIcon,
    this.icon,
    this.currencyCode,
    required this.formProperty,
    required this.formValues,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: AppTheme.inputMargin,
      child: TextFormField(
        autofocus: false,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: colorScheme.onSurface,
        ),
        cursorColor: colorScheme.primary,
        onChanged: (value) {
          formValues[formProperty] = value;
        },
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Introduce una cantidad';
          }

          final numero = double.tryParse(value.replaceAll(',', '.'));

          if (numero == null) {
            return 'Introduce un número válido';
          }

          if (numero < 0) {
            return 'La cantidad no puede ser negativa';
          }

          return null;
        },
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: '0,00',
          hintStyle: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface.withValues(alpha: 0.3),
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          contentPadding: AppTheme.inputPadding,
          suffixIconConstraints: const BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
          suffixIcon: currencyCode != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 12, right: 12),
                  child: Center(
                    widthFactor: 1,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        currencyCode!,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
