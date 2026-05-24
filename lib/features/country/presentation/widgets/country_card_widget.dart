// features/country/presentation/widgets/country_card_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/country_entity.dart';
import '../cubit/country_cubit.dart';
import '../pages/detail_page.dart';

class CountryCardWidget extends StatelessWidget {
  final CountryEntity country;

  const CountryCardWidget({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      elevation: 0,
      color: const Color(0xFFF8F9FA),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(color: Color(0xFFE9ECEF), width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () {
          context.read<CountryCubit>().clearSelectedCountry();

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(country: country),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.network(
                  country.flagPng.isNotEmpty
                      ? country.flagPng
                      : 'https://via.placeholder.com/150',
                  width: 64.w,
                  height: 44.h,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: 64.w,
                      height: 44.h,
                      color: const Color(0xFFE9ECEF),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 64.w,
                    height: 44.h,
                    color: const Color(0xFFE9ECEF),
                    child: Icon(Icons.flag, color: Colors.grey, size: 20.r),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      country.commonName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.blackColor,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.location_city_rounded,
                          size: 14.r,
                          color: const Color(0xFF7F8C8D),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            country.capitals.isNotEmpty
                                ? country.capitals.first
                                : 'No Capital',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xFF7F8C8D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16.r,
                color: const Color(0xFFBDC3C7),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
