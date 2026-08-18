import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:post_app/features/dashboard/presentation/view/chat/chat_view.dart';
import 'package:post_app/features/dashboard/presentation/view/home/home_view.dart';
import 'package:post_app/features/dashboard/presentation/view/news/news_view.dart';
import 'package:post_app/features/dashboard/presentation/view/profile/profile_view.dart';
import 'package:post_app/features/dashboard/presentation/view/top_rate/top_view.dart';
import 'package:post_app/features/dashboard/presentation/widgets/dashboard/bottom_bar_item.dart';
import '../../../../../utils/app_colors.dart';
import '../../../../../utils/app_images.dart';

class DashboardView extends StatefulWidget {
  final int? initTab;

  const DashboardView({super.key, this.initTab});
  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int selectedTab = 0;
  dynamic tabData;

  @override
  void initState() {
    super.initState();
    if (widget.initTab != null) {
      selectedTab = widget.initTab!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: selectedTab == 0,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (selectedTab != 0) {
          changeTab(0);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.initColors().white,
        body: SafeArea(child: Stack(children: [_getBody()])),
        bottomNavigationBar: Container(
          padding: EdgeInsets.only(bottom: 15.h),
          decoration: BoxDecoration(
            color: AppColors.initColors().white,
            boxShadow: const [
              BoxShadow(
                offset: Offset(4, 0),
                blurRadius: 24,
                spreadRadius: 0,
                color: Color(0x3D000000),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              BottomBarItem(
                name: 'Home',
                selectedIcon: AppImages.svgHome,
                onTap: () => changeTab(0),
                isSelected: selectedTab == 0,
              ),
              BottomBarItem(
                name: 'Top Rate',
                selectedIcon: AppImages.svgRate,
                onTap: () => changeTab(1),
                isSelected: selectedTab == 1,
              ),
              BottomBarItem(
                name: 'News',
                selectedIcon: AppImages.svgNews,
                onTap: () => changeTab(2),
                isSelected: selectedTab == 2,
              ),
              BottomBarItem(
                name: 'Chat',
                selectedIcon: AppImages.svgChat,
                onTap: () => changeTab(3),
                isSelected: selectedTab == 3,
              ),
              BottomBarItem(
                name: 'Profile',
                selectedIcon: AppImages.svgProfile,
                onTap: () => changeTab(4),
                isSelected: selectedTab == 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void changeTab(int value, {dynamic data}) {
    setState(() {
      if (selectedTab != value) {
        selectedTab = value;
        tabData = data;
      }
    });
  }

  Widget _getBody() {
    switch (selectedTab) {
      case 0:
        return HomeView(onChangeTab: changeTab, data: tabData);
      case 1:
        return TopView(onChangeTab: changeTab, data: tabData);
      case 2:
        return NewsView(onChangeTab: changeTab, data: tabData);
      case 3:
        return ChatView(onChangeTab: changeTab, data: tabData);
      default:
        return ProfileView(onChangeTab: changeTab, data: tabData);
    }
  }
}
