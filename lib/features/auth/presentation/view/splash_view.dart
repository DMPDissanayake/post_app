import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:post_app/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:post_app/utils/app_colors.dart';
import 'package:post_app/utils/app_dimensions.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<DashboardBloc, DashboardState>(
          listener: (_, state) {},
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              Text(
                'Splash View',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: AppDimensions.kFontSize28,
                  letterSpacing: AppDimensions.kLetterSpacing10(0),
                  height: AppDimensions.kLineHeight28(0),
                  color: AppColors.initColors().onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
