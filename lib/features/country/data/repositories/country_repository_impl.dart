// features/country/data/repositories/country_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/country_entity.dart';
import '../../domain/repositories/country_repository.dart';
import '../datasources/country_remote_data_source.dart';

class CountryRepositoryImpl implements CountryRepository {
  final CountryRemoteDataSource remoteDataSource;
  CountryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<CountryEntity>>> getAllCountries() async {
    try {
      final models = await remoteDataSource.getAllCountries();
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CountryEntity>>> getCountriesByName(
    String name,
  ) async {
    try {
      final models = await remoteDataSource.getCountriesByName(name);
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CountryEntity>> getCountryByCode(String code) async {
    try {
      final model = await remoteDataSource.getCountryByCode(code);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CountryEntity>>> getCountriesByRegion(
    String region,
  ) async {
    try {
      final models = await remoteDataSource.getCountriesByRegion(region);
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
