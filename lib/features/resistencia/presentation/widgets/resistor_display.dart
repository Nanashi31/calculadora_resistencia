import 'package:calculadora_resistencia/core/theme/text_styles.dart';
import 'package:flutter/material.dart';

class ResistorDisplay extends StatelessWidget {
  final String value;

  const ResistorDisplay({Key? key, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Valor de la Resistencia:',
          style: bandLabelStyle,
        ),
        Text(
          value,
          style: resultLabelStyle,
        ),
      ],
    );
  }
}
