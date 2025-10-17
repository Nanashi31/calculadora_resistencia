import 'package:equatable/equatable.dart';

class Resistor extends Equatable {
  final String band1;
  final String band2;
  final String band3;
  final String band4;
  final double value;

  const Resistor({
    required this.band1,
    required this.band2,
    required this.band3,
    required this.band4,
    required this.value,
  });

  @override
  List<Object> get props => [band1, band2, band3, band4, value];
}
