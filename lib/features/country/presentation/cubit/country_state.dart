// features/country/presentation/cubit/country_state.dart
import 'package:equatable/equatable.dart';
import '../../domain/entities/country_entity.dart';

enum CountryStatus { initial, loading, success, error }

class CountryState extends Equatable {
  final CountryStatus status;
  final List<CountryEntity> countries;
  final List<CountryEntity> filteredCountries;
  final CountryEntity? selectedCountry;
  final String? errorMessage;
  final String searchQuery;
  final String? selectedRegion;

  const CountryState({
    this.status = CountryStatus.initial,
    this.countries = const [],
    this.filteredCountries = const [],
    this.selectedCountry,
    this.errorMessage,
    this.searchQuery = '',
    this.selectedRegion,
  });

  CountryState copyWith({
    CountryStatus? status,
    List<CountryEntity>? countries,
    List<CountryEntity>? filteredCountries,
    CountryEntity? selectedCountry,
    String? errorMessage,
    String? searchQuery,
    String? selectedRegion,
    bool clearSelectedCountry = false,
    bool clearRegion = false,
  }) {
    return CountryState(
      status: status ?? this.status,
      countries: countries ?? this.countries,
      filteredCountries: filteredCountries ?? this.filteredCountries,
      selectedCountry: clearSelectedCountry
          ? null
          : selectedCountry ?? this.selectedCountry,
      errorMessage: errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedRegion: clearRegion
          ? null
          : selectedRegion ?? this.selectedRegion,
    );
  }

  @override
  List<Object?> get props => [
    status,
    countries,
    filteredCountries,
    selectedCountry,
    errorMessage,
    searchQuery,
    selectedRegion,
  ];
}
