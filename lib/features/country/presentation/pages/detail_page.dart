// features/country/presentation/pages/detail_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/country_entity.dart';
import '../cubit/country_cubit.dart';
import '../cubit/country_state.dart';
import '../widgets/border_countries_section.dart';
import '../widgets/country_info_section.dart';
import '../widgets/detail_app_bar.dart';
import '../widgets/hero_image_banner.dart';

class DetailPage extends StatelessWidget {
  final CountryEntity country;

  const DetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: DetailAppBar(title: country.commonName),
      body: BlocBuilder<CountryCubit, CountryState>(
        buildWhen: (previous, current) {
          return previous.status != current.status ||
              previous.selectedCountry != current.selectedCountry;
        },
        builder: (context, state) {
          if (state.status == CountryStatus.loading) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
                strokeWidth: 3.w,
              ),
            );
          }
          if (state.status == CountryStatus.error) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 48.r,
                      color: Colors.red,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      state.errorMessage ?? 'Məlumat alınarkən xəta baş verdi.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    ElevatedButton(
                      onPressed: () => context
                          .read<CountryCubit>()
                          .getCountryDetail(country.cca3),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Yenidən yoxla'),
                    ),
                  ],
                ),
              ),
            );
          }
          final liveCountry = state.selectedCountry ?? country;
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeroImageBanner(imageUrl: liveCountry.flagPng),
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CountryInfoSection(country: liveCountry),
                      SizedBox(height: 24.h),
                      BorderCountriesSection(country: liveCountry),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
