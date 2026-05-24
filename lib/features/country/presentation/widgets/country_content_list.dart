// features/country/presentation/widgets/country_content_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cubit/country_cubit.dart';
import '../cubit/country_state.dart';
import 'country_card_widget.dart';

class CountryContentList extends StatelessWidget {
  const CountryContentList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryState>(
      buildWhen: (previous, current) {
        return previous.status != current.status ||
            previous.filteredCountries != current.filteredCountries;
      },
      builder: (context, state) {
        if (state.status == CountryStatus.loading && state.countries.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }
        if (state.status == CountryStatus.error && state.countries.isEmpty) {
          return Center(
            child: Text(
              'Error: ${state.errorMessage}',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          );
        }

        if (state.status == CountryStatus.success &&
            state.filteredCountries.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                'No countries found matching your criteria.',
                style: TextStyle(
                  color: Color(0xFF7F8C8D),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          itemCount: state.filteredCountries.length,
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final country = state.filteredCountries[index];
            return CountryCardWidget(
              key: ValueKey(country.cca3),
              country: country,
            );
          },
        );
      },
    );
  }
}
