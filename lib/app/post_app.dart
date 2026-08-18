import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:post_app/utils/app_colors.dart';
import 'package:post_app/utils/app_constants.dart';
import 'package:post_app/utils/navigation_routes.dart';

class PostApp extends StatelessWidget {
  const PostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppConstants.appName,
        initialRoute: Routes.kSplashView,
        onGenerateRoute: Routes.generateRoute,
        theme: ThemeData(
          fontFamily: 'AvenirArabic',
          primaryColor: AppColors.initColors().primary1,
          scaffoldBackgroundColor: AppColors.initColors().white,
        ),
      ),
    );
  }
}
