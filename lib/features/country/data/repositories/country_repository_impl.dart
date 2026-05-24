// features/country/data/repositories/country_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/country_entity.dart';
import '../../domain/repositories/country_repository.dart';
import '../datasources/country_local_data_source.dart';
import '../datasources/country_remote_data_source.dart';

class CountryRepositoryImpl implements CountryRepository {
  final CountryRemoteDataSource remoteDataSource;
  final CountryLocalDataSource localDataSource;

  CountryRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<CountryEntity>>> getAllCountries() async {
    try {
      final localModels = await localDataSource.getLastCountries();
      return Right(localModels.map((m) => m.toEntity()).toList());
    } catch (_) {
      try {
        final remoteModels = await remoteDataSource.getAllCountries();

        await localDataSource.cacheCountries(remoteModels);

        return Right(remoteModels.map((m) => m.toEntity()).toList());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return Left(UnknownFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, CountryEntity>> getCountryByCode(String code) async {
    try {
      final localModels = await localDataSource.getLastCountries();
      final model = localModels.firstWhere(
        (m) => m.cca3.toLowerCase() == code.toLowerCase(),
      );
      return Right(model.toEntity());
    } catch (_) {
      try {
        final remoteModel = await remoteDataSource.getCountryByCode(code);
        return Right(remoteModel.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      } catch (e) {
        return Left(UnknownFailure(e.toString()));
      }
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
