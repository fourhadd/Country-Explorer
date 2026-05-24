// features/country/presentation/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/search_bar.dart'; // Əgər fərqli yerdədirsə, yolu dəqiqləşdirin
import '../cubit/country_cubit.dart'; // Mütləq əlavə edilməlidir
import '../widgets/country_content_list.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/random_country_fab.dart';
import '../widgets/region_filter_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(),
      floatingActionButton: RandomCountryFab(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),
              CustomSearchBar(
                onChanged: (query) =>
                    context.read<CountryCubit>().searchCountries(query),
              ),
              SizedBox(height: 16.h),
              RegionFilterSection(),
              SizedBox(height: 24.h),
              Text(
                'Featured Destinations',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blackColor,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 14.h),
              Expanded(child: CountryContentList()),
            ],
          ),
        ),
      ),
    );
  }
}
