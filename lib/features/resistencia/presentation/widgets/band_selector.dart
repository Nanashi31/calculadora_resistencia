import 'package:calculadora_resistencia/core/theme/text_styles.dart';
import 'package:flutter/material.dart';

class BandSelector extends StatelessWidget {
  final String label;
  final String currentValue;
  final List<String> items;
  final ValueChanged<String> onChanged;

  const BandSelector({
    Key? key,
    required this.label,
    required this.currentValue,
    required this.items,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: bandLabelStyle),
        DropdownButton<String>(
          value: currentValue,
          items: items.map((String color) {
            return DropdownMenuItem<String>(
              value: color,
              child: Text(color),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
        ),
      ],
    );
  }
}
