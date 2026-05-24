// features/country/data/datasources/country_remote_data_source.dart
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failures.dart';
import '../models/country_model.dart';

abstract class CountryRemoteDataSource {
  Future<List<CountryModel>> getAllCountries();
  Future<List<CountryModel>> getCountriesByName(String name);
  Future<CountryModel> getCountryByCode(String code);
  Future<List<CountryModel>> getCountriesByRegion(String region);
}

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  final Dio dio;
  CountryRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<CountryModel>> getAllCountries() async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.allCountries}',
        queryParameters: {'fields': ApiConstants.defaultFields},
      );
      final list = response.data as List<dynamic>;
      return list
          .map((e) => CountryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_extractMessage(e));
    }
  }

  @override
  Future<List<CountryModel>> getCountriesByName(String name) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.countryByName}/$name',
      );
      final list = response.data as List<dynamic>;
      return list
          .map((e) => CountryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_extractMessage(e));
    }
  }

  @override
  Future<CountryModel> getCountryByCode(String code) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.countryByCode}/$code',
      );
      final list = response.data as List<dynamic>;
      if (list.isEmpty) throw const ServerException('Ölkə tapılmadı');
      return CountryModel.fromJson(list.first as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException(_extractMessage(e));
    }
  }

  @override
  Future<List<CountryModel>> getCountriesByRegion(String region) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.countriesByRegion}/$region',
      );
      final list = response.data as List<dynamic>;
      return list
          .map((e) => CountryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_extractMessage(e));
    }
  }

  String _extractMessage(DioException e) {
    try {
      final data = e.response?.data;
      if (data is Map) return data['message'] as String? ?? e.toString();
      return e.toString();
    } catch (_) {
      return e.toString();
    }
  }
}
