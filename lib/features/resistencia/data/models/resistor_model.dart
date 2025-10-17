import 'package:calculadora_resistencia/features/resistencia/domain/entities/resistor.dart';

class ResistorModel extends Resistor {
  const ResistorModel({
    required String band1,
    required String band2,
    required String band3,
    required String band4,
    required double value,
  }) : super(
          band1: band1,
          band2: band2,
          band3: band3,
          band4: band4,
          value: value,
        );

  factory ResistorModel.fromJson(Map<String, dynamic> json) {
    return ResistorModel(
      band1: json['band1'],
      band2: json['band2'],
      band3: json['band3'],
      band4: json['band4'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'band1': band1,
      'band2': band2,
      'band3': band3,
      'band4': band4,
      'value': value,
    };
  }
}
