import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:post_app/utils/app_dimensions.dart';
import '../../../../../../utils/app_colors.dart';

class BottomBarItem extends StatelessWidget {
  final String selectedIcon;
  final VoidCallback onTap;
  final bool isSelected;
  final String? name;

  const BottomBarItem({
    super.key,
    required this.selectedIcon,
    required this.onTap,
    this.name,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              selectedIcon,
              height: 20.h,
              color: isSelected
                  ? AppColors.initColors().primary1
                  : AppColors.initColors().secondary,
            ),
            SizedBox(height: 4.h),
            Text(
              name ?? '',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: AppDimensions.kFontSize12,
                letterSpacing: AppDimensions.kLetterSpacing12(0),
                height: AppDimensions.kLineHeight12(16),
                color: isSelected
                    ? AppColors.initColors().primary1
                    : AppColors.initColors().secondary,
              ),
            ),
            // Added small padding at bottom to keep text from touching the edge
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}
