import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:calculadora_resistencia/core/errors/failures.dart';
import 'package:calculadora_resistencia/core/usecases/usecase.dart';
import 'package:calculadora_resistencia/features/resistencia/domain/entities/resistor.dart';
import 'package:calculadora_resistencia/features/resistencia/domain/repositories/resistor_repository.dart';

class CalculateResistorValue extends UseCase<Resistor, Params> {
  final ResistorRepository repository;

  CalculateResistorValue(this.repository);

  @override
  Future<Either<Failure, Resistor>> call(Params params) async {
    return await repository.calculateResistorValue(params.band1, params.band2, params.band3, params.band4);
  }
}

class Params extends Equatable {
  final String band1;
  final String band2;
  final String band3;
  final String band4;

  const Params({required this.band1, required this.band2, required this.band3, required this.band4});

  @override
  List<Object> get props => [band1, band2, band3, band4];
}
