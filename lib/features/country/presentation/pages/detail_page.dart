// features/country/presentation/pages/detail_page.dart
import 'package:country_explorer/features/country/presentation/widgets/border_countries_section.dart';
import 'package:country_explorer/features/country/presentation/widgets/country_info_section.dart';
import 'package:country_explorer/features/country/presentation/widgets/detail_app_bar.dart';
import 'package:country_explorer/features/country/presentation/widgets/hero_image_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/country_entity.dart';
import '../cubit/country_cubit.dart';
import '../cubit/country_state.dart';

class DetailPage extends StatelessWidget {
  final CountryEntity country;

  const DetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryState>(
      buildWhen: (previous, current) {
        return previous.status != current.status ||
            previous.selectedCountry != current.selectedCountry;
      },
      builder: (context, state) {
        CountryEntity liveCountry = country;
        Widget bodyContent = _buildDetailContent(context, liveCountry);

        if (state.status == CountryStatus.loading) {
          bodyContent = Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        } else if (state.status == CountryStatus.error) {
          bodyContent = Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.errorMessage ?? 'An error occurred.',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 12.h),
                ElevatedButton(
                  onPressed: () => context
                      .read<CountryCubit>()
                      .getCountryDetail(country.cca3),
                  child: Text('Retry'),
                ),
              ],
            ),
          );
        } else if (state.status == CountryStatus.success &&
            state.selectedCountry != null) {
          liveCountry = state.selectedCountry!;
          bodyContent = _buildDetailContent(context, liveCountry);
        }
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: DetailAppBar(title: liveCountry.commonName),
          body: bodyContent,
        );
      },
    );
  }

  Widget _buildDetailContent(
    BuildContext context,
    CountryEntity targetCountry,
  ) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeroImageBanner(imageUrl: targetCountry.flagPng),
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CountryInfoSection(country: targetCountry),
                SizedBox(height: 24.h),
                BorderCountriesSection(country: targetCountry),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
