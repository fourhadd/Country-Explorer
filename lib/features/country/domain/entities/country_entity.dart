// features/country/domain/entities/country_entity.dart
import 'package:equatable/equatable.dart';

class CountryEntity extends Equatable {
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

  const CountryEntity({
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

  @override
  List<Object?> get props => [
    commonName,
    officialName,
    cca2,
    cca3,
    region,
    subregion,
    population,
    capitals,
    flagPng,
    flagSvg,
    flagAlt,
    languages,
    borders,
  ];
}
