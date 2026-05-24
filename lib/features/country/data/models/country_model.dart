// features/country/data/models/country_model.dart
import '../../domain/entities/country_entity.dart';

class CountryModel {
  final String commonName;
  final String officialName;
  final String cca2;
  final String cca3;
  final String region;
  final String subregion;
  final int population;
  final List<String> capitals;
  final String flagPng;
  final String flagSvg;
  final String flagAlt;
  final Map<String, String> languages;
  final List<String> borders;

  const CountryModel({
    required this.commonName,
    required this.officialName,
    required this.cca2,
    required this.cca3,
    required this.region,
    required this.subregion,
    required this.population,
    required this.capitals,
    required this.flagPng,
    required this.flagSvg,
    required this.flagAlt,
    required this.languages,
    required this.borders,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    final nameObj = json['name'] as Map<String, dynamic>? ?? {};
    final commonName = nameObj['common'] as String? ?? '';
    final officialName = nameObj['official'] as String? ?? '';

    final flagsObj = json['flags'] as Map<String, dynamic>? ?? {};
    final flagPng = flagsObj['png'] as String? ?? '';
    final flagSvg = flagsObj['svg'] as String? ?? '';
    final flagAlt = flagsObj['alt'] as String? ?? '';

    final capitalsList = json['capital'] as List<dynamic>? ?? [];
    final capitals = capitalsList.map((e) => e.toString()).toList();

    final langObj = json['languages'] as Map<String, dynamic>? ?? {};
    final languages = langObj.map((k, v) => MapEntry(k, v.toString()));

    final bordersList = json['borders'] as List<dynamic>? ?? [];
    final borders = bordersList.map((e) => e.toString()).toList();

    return CountryModel(
      commonName: commonName,
      officialName: officialName,
      cca2: json['cca2'] as String? ?? '',
      cca3: json['cca3'] as String? ?? '',
      region: json['region'] as String? ?? '',
      subregion: json['subregion'] as String? ?? '',
      population: (json['population'] as num?)?.toInt() ?? 0,
      capitals: capitals,
      flagPng: flagPng,
      flagSvg: flagSvg,
      flagAlt: flagAlt,
      languages: languages,
      borders: borders,
    );
  }

  Map<String, dynamic> toJson() => {
    'name': {'common': commonName, 'official': officialName},
    'cca2': cca2,
    'cca3': cca3,
    'region': region,
    'subregion': subregion,
    'population': population,
    'capital': capitals,
    'flags': {'png': flagPng, 'svg': flagSvg, 'alt': flagAlt},
    'languages': languages,
    'borders': borders,
  };

  CountryEntity toEntity() => CountryEntity(
    commonName: commonName,
    officialName: officialName,
    cca2: cca2,
    cca3: cca3,
    region: region,
    subregion: subregion,
    population: population,
    capitals: capitals,
    flagPng: flagPng,
    flagSvg: flagSvg,
    flagAlt: flagAlt,
    languages: languages,
    borders: borders,
  );
}
