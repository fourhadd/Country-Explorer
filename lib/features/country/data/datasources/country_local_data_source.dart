// features/country/data/datasources/country_local_data_source.dart
import 'package:get_storage/get_storage.dart';
import '../models/country_model.dart';

abstract class CountryLocalDataSource {
  Future<List<CountryModel>> getLastCountries();
  Future<void> cacheCountries(List<CountryModel> countriesToCache);
}

class CountryLocalDataSourceImpl implements CountryLocalDataSource {
  final GetStorage storage;

  CountryLocalDataSourceImpl({required this.storage});

  static const String _cachedCountriesKey = 'CACHED_COUNTRIES';

  @override
  Future<void> cacheCountries(List<CountryModel> countriesToCache) async {
    final jsonList = countriesToCache
        .map((country) => country.toJson())
        .toList();
    await storage.write(_cachedCountriesKey, jsonList);
  }

  @override
  Future<List<CountryModel>> getLastCountries() async {
    final List<dynamic>? jsonList = storage.read(_cachedCountriesKey);

    if (jsonList != null && jsonList.isNotEmpty) {
      return jsonList.map((json) {
        return CountryModel.fromJson(Map<String, dynamic>.from(json));
      }).toList();
    } else {
      throw Exception("Keşdə məlumat tapılmadı");
    }
  }
}
