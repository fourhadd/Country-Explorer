// features/country/data/datasources/country_remote_data_source.dart
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../models/country_model.dart';

abstract class CountryRemoteDataSource {
  Future<List<CountryModel>> getAllCountries();
  Future<List<CountryModel>> getCountriesByName(String name);
  Future<CountryModel> getCountryByCode(String code);
  Future<List<CountryModel>> getCountriesByRegion(String region);
}

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  final DioClient dioClient;

  CountryRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<CountryModel>> getAllCountries() async {
    try {
      final response = await dioClient.get(
        ApiConstants.allCountries,
        queryParameters: {'fields': ApiConstants.defaultFields},
      );
      final list = response.data as List<dynamic>;
      return list
          .map((e) => CountryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _processDioError(e);
    }
  }

  @override
  Future<List<CountryModel>> getCountriesByName(String name) async {
    try {
      final response = await dioClient.get(
        '${ApiConstants.countryByName}/$name',
      );
      final list = response.data as List<dynamic>;
      return list
          .map((e) => CountryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _processDioError(e);
    }
  }

  @override
  Future<CountryModel> getCountryByCode(String code) async {
    try {
      final response = await dioClient.get(
        '${ApiConstants.countryByCode}/$code',
      );
      final list = response.data as List<dynamic>;
      if (list.isEmpty) throw const ServerException('Ölkə tapılmadı');
      return CountryModel.fromJson(list.first as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _processDioError(e);
    }
  }

  @override
  Future<List<CountryModel>> getCountriesByRegion(String region) async {
    try {
      final response = await dioClient.get(
        '${ApiConstants.countriesByRegion}/$region',
      );
      final list = response.data as List<dynamic>;
      return list
          .map((e) => CountryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _processDioError(e);
    }
  }

  ServerException _processDioError(DioException e) {
    if (e.error is ServerException) {
      return e.error as ServerException;
    } else if (e.error is NetworkException) {
      final netErr = e.error as NetworkException;
      return ServerException(netErr.message);
    }
    return ServerException(e.message ?? 'Bilinməyən xəta baş verdi');
  }
}
