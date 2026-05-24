// core/widgets/search_bar.dart
import 'package:country_explorer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final String hintText;

  const CustomSearchBar({
    super.key,
    this.onChanged,
    this.controller,
    this.hintText = 'Search countries, capitals...',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56.h,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F7F6),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFCFD8DC), width: 1.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Center(
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          textAlignVertical: TextAlignVertical.center,
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.textColor,
            fontWeight: FontWeight.w500,
          ),
          cursorColor: AppColors.primaryColor,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.zero,
            border: InputBorder.none,

            prefixIcon: Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: Icon(
                Icons.search,
                color: const Color(0xFF7F8C8D),
                size: 22.r,
              ),
            ),
            prefixIconConstraints: BoxConstraints(
              minWidth: 22.w,
              minHeight: 22.h,
            ),

            hintText: hintText,
            hintStyle: TextStyle(
              color: const Color(0xFF95A5A6),
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
