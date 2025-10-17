import 'package:dartz/dartz.dart';
import 'package:calculadora_resistencia/core/errors/failures.dart';
import 'package:calculadora_resistencia/features/resistencia/domain/entities/resistor.dart';

abstract class ResistorRepository {
  Future<Either<Failure, Resistor>> calculateResistorValue(String band1, String band2, String band3, String band4);
}
