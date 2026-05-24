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
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Material(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () {
            context.read<CountryCubit>().getCountryDetail(country.cca3);

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(country: country),
              ),
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                _buildFlagImage(),
                SizedBox(width: 16.w),
                Expanded(child: _buildCardMetadata()),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.primaryColor,
                  size: 24.r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFlagImage() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 6),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: Image.network(
          country.flagPng.isNotEmpty
              ? country.flagPng
              : 'https://via.placeholder.com/150',
          width: 64.w,
          height: 44.h,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(width: 64.w, height: 44.h, color: Colors.grey);
          },
          errorBuilder: (context, error, stackTrace) => Container(
            width: 64.w,
            height: 44.h,
            color: Colors.grey,
            child: Icon(Icons.flag, color: Colors.grey, size: 20.r),
          ),
        ),
      ),
    );
  }

  Widget _buildCardMetadata() {
    final capital = country.capitals.isNotEmpty
        ? country.capitals.first
        : 'N/A';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          country.commonName,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.blackColor,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4.h),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 14.r,
              color: Color(0xFF7F8C8D),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                capital,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF7F8C8D),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
