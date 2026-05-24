// features/country/presentation/widgets/border_countries_section.dart
import 'package:country_explorer/features/country/presentation/cubit/country_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/country_entity.dart';

class BorderCountriesSection extends StatelessWidget {
  final CountryEntity country;
  const BorderCountriesSection({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    final bool isIsland = country.borders.isEmpty;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Color(0xFFECEFF1), width: 1.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.share_location_rounded,
                color: AppColors.primaryColor,
                size: 20.r,
              ),
              SizedBox(width: 8.w),
              Text(
                'Border Countries',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.blackColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            isIsland
                ? '${country.commonName} is an island nation and does not share land borders with any other country.'
                : 'Neighboring countries sharing land borders:',
            style: TextStyle(
              fontSize: 13.sp,
              color: Color(0xFF7F8C8D),
              height: 1.4,
            ),
          ),
          SizedBox(height: 12.h),
          if (isIsland)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: Color(0xFFF4F6F6),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                'None',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7F8C8D),
                ),
              ),
            )
          else
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: country.borders.map((borderCode) {
                return GestureDetector(
                  onTap: () {
                    context.read<CountryCubit>().getCountryDetail(borderCode);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.primaryColor),
                    ),
                    child: Text(
                      borderCode,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}
