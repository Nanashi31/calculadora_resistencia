import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:calculadora_resistencia/features/resistencia/presentation/cubit/resistor_state.dart';

class ResistorCubit extends Cubit<ResistorState> {
  ResistorCubit() : super(const ResistorState());

  final Map<String, int> _colorValues = {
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

  final Map<String, double> _multiplierValues = {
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

  final Map<String, String> _toleranceValues = {
    'brown': '±1%',
    'red': '±2%',
    'green': '±0.5%',
    'blue': '±0.25%',
    'violet': '±0.1%',
    'grey': '±0.05%',
    'gold': '±5%',
    'silver': '±10%',
  };

  void setBand1(String color) => emit(state.copyWith(band1: color));

  void setBand2(String color) => emit(state.copyWith(band2: color));

  void setMultiplier(String color) => emit(state.copyWith(multiplier: color));

  void setTolerance(String color) => emit(state.copyWith(tolerance: color));

  void calculateResult() {
    final firstDigit = _colorValues[state.band1.toLowerCase()] ?? 0;
    final secondDigit = _colorValues[state.band2.toLowerCase()] ?? 0;
    final multiplier = _multiplierValues[state.multiplier.toLowerCase()] ?? 1;
    final tolerance = _toleranceValues[state.tolerance.toLowerCase()] ?? '';

    final value = (firstDigit * 10 + secondDigit) * multiplier;

    emit(state.copyWith(result: '$value Ohms $tolerance'));
  }
}