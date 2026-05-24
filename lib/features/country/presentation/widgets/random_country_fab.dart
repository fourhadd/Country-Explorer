// features/country/presentation/widgets/random_country_fab.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/country_cubit.dart';
import '../cubit/country_state.dart';
import '../pages/detail_page.dart';

class RandomCountryFab extends StatelessWidget {
  const RandomCountryFab({super.key});
  static final Random _random = Random();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryState>(
      buildWhen: (previous, current) =>
          previous.countries.length != current.countries.length,
      builder: (context, state) {
        if (state.countries.isEmpty) return const SizedBox.shrink();

        return FloatingActionButton.extended(
          backgroundColor: AppColors.primaryColor,
          elevation: 4,
          onPressed: () {
            final randomIndex = _random.nextInt(state.countries.length);
            final targetCountry = state.countries[randomIndex];
            context.read<CountryCubit>().getCountryDetail(targetCountry.cca3);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailPage(country: targetCountry),
              ),
            );
          },
          icon: Icon(Icons.shuffle, size: 18.r, color: Colors.white),
          label: Text(
            'Random',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      },
    );
  }
}
