// features/country/presentation/cubit/country_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_countries_usecase.dart';
import '../../domain/usecases/get_country_detail_usecase.dart';
import 'country_state.dart';

class CountryCubit extends Cubit<CountryState> {
  final GetCountriesUseCase getCountriesUseCase;
  final GetCountryDetailUseCase getCountryDetailUseCase;

  CountryCubit({
    required this.getCountriesUseCase,
    required this.getCountryDetailUseCase,
  }) : super(const CountryState());

  Future<void> getCountries() async {
    emit(state.copyWith(status: CountryStatus.loading));

    final result = await getCountriesUseCase();

    if (isClosed) return;

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CountryStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (countries) {
        final sorted = [...countries]
          ..sort((a, b) => a.commonName.compareTo(b.commonName));
        emit(
          state.copyWith(
            status: CountryStatus.success,
            countries: sorted,
            filteredCountries: sorted,
          ),
        );
      },
    );
  }

  Future<void> getCountryDetail(String code) async {
    emit(
      state.copyWith(status: CountryStatus.loading, clearSelectedCountry: true),
    );

    final result = await getCountryDetailUseCase(
      GetCountryDetailParams(code: code),
    );

    if (isClosed) return;

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CountryStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (country) => emit(
        state.copyWith(status: CountryStatus.success, selectedCountry: country),
      ),
    );
  }

  void searchCountries(String query) {
    final lower = query.toLowerCase().trim();

    if (lower.isEmpty) {
      emit(state.copyWith(searchQuery: '', filteredCountries: state.countries));
      return;
    }

    final filtered = state.countries
        .where(
          (c) =>
              c.commonName.toLowerCase().contains(lower) ||
              c.officialName.toLowerCase().contains(lower) ||
              c.cca2.toLowerCase() == lower ||
              c.cca3.toLowerCase() == lower ||
              c.capitals.any(
                (capital) => capital.toLowerCase().contains(lower),
              ),
        )
        .toList();

    emit(state.copyWith(searchQuery: query, filteredCountries: filtered));
  }

  void filterByRegion(String? region) {
    if (region == null || region.isEmpty) {
      emit(
        state.copyWith(
          clearRegion: true,
          filteredCountries: state.countries,
          searchQuery: '',
        ),
      );
      return;
    }

    final filtered = state.countries
        .where((c) => c.region.toLowerCase() == region.toLowerCase())
        .toList();

    emit(
      state.copyWith(
        selectedRegion: region,
        filteredCountries: filtered,
        searchQuery: '',
      ),
    );
  }

  void clearSelectedCountry() {
    emit(
      CountryState(
        countries: state.countries,
        filteredCountries: state.filteredCountries,
        selectedRegion: state.selectedRegion,
        searchQuery: state.searchQuery,
        status: CountryStatus.success,
        selectedCountry: null,
      ),
    );
  }

  void clearError() {
    emit(state.copyWith(status: CountryStatus.initial));
  }
}
