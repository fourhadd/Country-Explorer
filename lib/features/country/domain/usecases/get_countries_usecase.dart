// features/country/domain/usecases/get_countries_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/country_entity.dart';
import '../repositories/country_repository.dart';

class GetCountriesUseCase {
  final CountryRepository repository;
  GetCountriesUseCase(this.repository);

  Future<Either<Failure, List<CountryEntity>>> call() {
    return repository.getAllCountries();
  }
}
