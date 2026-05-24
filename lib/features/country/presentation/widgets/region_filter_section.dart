// features/country/presentation/widgets/region_filter_section.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/country_cubit.dart';
import '../cubit/country_state.dart';

class RegionFilterSection extends StatelessWidget {
  const RegionFilterSection({super.key});

  static const List<String> _regions = [
    'All',
    'Asia',
    'Europe',
    'Africa',
    'Americas',
    'Oceania',
  ];
  static const _scrollPhysics = BouncingScrollPhysics();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryState>(
      buildWhen: (previous, current) =>
          previous.selectedRegion != current.selectedRegion,
      builder: (context, state) {
        final currentRegion = state.selectedRegion ?? 'All';

        return SizedBox(
          height: 38.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _regions.length,
            physics: _scrollPhysics,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              final regionName = _regions[index];
              final isSelected =
                  currentRegion.toLowerCase() == regionName.toLowerCase();

              return GestureDetector(
                onTap: () {
                  if (!isSelected) {
                    final filterValue = regionName == 'All' ? null : regionName;
                    context.read<CountryCubit>().filterByRegion(filterValue);
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.only(right: 12.w),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryColor
                        : Color(0xFFF4F7F6),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    regionName,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Color(0xFF6C7A7B),
                      fontSize: 14.sp,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
