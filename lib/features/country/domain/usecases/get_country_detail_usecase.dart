// features/country/domain/usecases/get_country_detail_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/country_entity.dart';
import '../repositories/country_repository.dart';

class GetCountryDetailParams {
  final String code;
  const GetCountryDetailParams({required this.code});
}

class GetCountryDetailUseCase {
  final CountryRepository repository;
  GetCountryDetailUseCase(this.repository);

  Future<Either<Failure, CountryEntity>> call(GetCountryDetailParams params) {
    return repository.getCountryByCode(params.code);
  }
}
