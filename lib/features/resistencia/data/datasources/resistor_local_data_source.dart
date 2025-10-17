import 'package:calculadora_resistencia/features/resistencia/data/models/resistor_model.dart';

abstract class ResistorLocalDataSource {
  Future<ResistorModel> calculateResistorValue(String band1, String band2, String band3, String band4);
}

class ResistorLocalDataSourceImpl implements ResistorLocalDataSource {
  @override
  Future<ResistorModel> calculateResistorValue(String band1, String band2, String band3, String band4) {
    // This is a simplified implementation. A real implementation would have more complex logic.
    final colorValues = {
      'black': 0,
      'brown': 1,
      'red': 2,
      'orange': 3,
      'yellow': 4,
      'green': 5,
      'blue': 6,
      'violet': 7,
      'grey': 8,
      'white': 9,
    };

    final multiplierValues = {
      'black': 1,
      'brown': 10,
      'red': 100,
      'orange': 1000,
      'yellow': 10000,
      'green': 100000,
      'blue': 1000000,
      'gold': 0.1,
      'silver': 0.01,
    };

    final firstDigit = colorValues[band1.toLowerCase()] ?? 0;
    final secondDigit = colorValues[band2.toLowerCase()] ?? 0;
    final multiplier = multiplierValues[band3.toLowerCase()] ?? 1;

    final value = (firstDigit * 10 + secondDigit) * multiplier;

    return Future.value(ResistorModel(band1: band1, band2: band2, band3: band3, band4: band4, value: value));
  }
}
