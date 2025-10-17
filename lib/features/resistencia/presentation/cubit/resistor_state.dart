import 'package:equatable/equatable.dart';

class ResistorState extends Equatable {
  final String band1;
  final String band2;
  final String multiplier;
  final String tolerance;
  final String result;

  const ResistorState({
    this.band1 = 'black',
    this.band2 = 'black',
    this.multiplier = 'black',
    this.tolerance = 'gold',
    this.result = ''
  });

  ResistorState copyWith({
    String? band1,
    String? band2,
    String? multiplier,
    String? tolerance,
    String? result,
  }) {
    return ResistorState(
      band1: band1 ?? this.band1,
      band2: band2 ?? this.band2,
      multiplier: multiplier ?? this.multiplier,
      tolerance: tolerance ?? this.tolerance,
      result: result ?? this.result,
    );
  }

  @override
  List<Object> get props => [band1, band2, multiplier, tolerance, result];
}