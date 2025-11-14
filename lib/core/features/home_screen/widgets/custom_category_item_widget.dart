import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/styles/app_colors.dart';
import 'package:news_app/core/styles/app_text_styles.dart';

class CustomCategoryItemWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onPressed;

  const CustomCategoryItemWidget({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: isSelected ? AppColors.primaryColor.withOpacity(0.2) : Colors.transparent,
          side: BorderSide(color: AppColors.primaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(56.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 6.h),
        ),
        child: Text(
          title,
          style: AppTextStyles.black14SemiBold,
        ),
      ),
    );
  }
}