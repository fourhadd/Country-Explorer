// features/country/presentation/widgets/custom_search_bar.dart
import 'package:country_explorer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchBar extends StatefulWidget {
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
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        color: Color(0xFFF4F7F6),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Color(0xFFCFD8DC), width: 1.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Center(
        child: TextField(
          controller: _controller,
          onChanged: widget.onChanged,
          style: TextStyle(fontSize: 15.sp, color: AppColors.blackColor),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
            border: InputBorder.none,
            icon: Icon(Icons.search, color: AppColors.primaryColor, size: 22),
          ),
        ),
      ),
    );
  }
}
