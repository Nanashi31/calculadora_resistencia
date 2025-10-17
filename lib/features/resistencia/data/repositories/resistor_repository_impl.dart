import 'package:dartz/dartz.dart';
import 'package:calculadora_resistencia/core/errors/exceptions.dart';
import 'package:calculadora_resistencia/core/errors/failures.dart';
import 'package:calculadora_resistencia/features/resistencia/data/datasources/resistor_local_data_source.dart';
import 'package:calculadora_resistencia/features/resistencia/domain/entities/resistor.dart';
import 'package:calculadora_resistencia/features/resistencia/domain/repositories/resistor_repository.dart';

class ResistorRepositoryImpl implements ResistorRepository {
  final ResistorLocalDataSource localDataSource;

  ResistorRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Resistor>> calculateResistorValue(
      String band1, String band2, String band3, String band4) async {
    try {
      final resistor = await localDataSource.calculateResistorValue(band1, band2, band3, band4);
      return Right(resistor);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
