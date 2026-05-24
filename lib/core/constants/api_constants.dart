// core/constants/api_constants.dart
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://restcountries.com/v3.1';

  static const String allCountries = '/all';
  static const String countryByName = '/name';
  static const String countryByCode = '/alpha';
  static const String countriesByRegion = '/region';

  static const String defaultFields =
      'name,capital,region,subregion,population,flags,cca2,cca3,languages,borders';
}
