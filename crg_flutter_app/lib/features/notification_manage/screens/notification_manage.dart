import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/bottom_nav_bar.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/features/notification_manage/widgets/to_me_list_section.dart';
import 'package:flutter/material.dart';

class NotificationManagePage extends StatelessWidget {
  const NotificationManagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          bottomNavigationBar: CustomBottomNavBar(selectedIndex: 3),
          backgroundColor: AppColors.grey2Color,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(100),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppBar(
                elevation: 0,
                backgroundColor: AppColors.grey2Color,
                centerTitle: true,
                title: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(Strings.notificationManage, style: Styles().subTitleSemiBold(AppColors.mainBlackColor)),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: IconButton(
                      onPressed: () => router.push(Routes.createNewNotificationDetails),
                      icon: Icon(CRGIcon1.add, size: 20, color: AppColors.mainBlackColor),
                    ),
                  ),
                ],
                bottom: TabBar(
                  dividerColor: AppColors.primaryColor,
                  dividerHeight: 6,
                  indicatorColor: AppColors.primaryColor,
                  labelStyle: Styles().smallBodyTextSemibold(AppColors.primaryColor),
                  unselectedLabelStyle: Styles().smallBodyTextSemibold(AppColors.grey1Color),
                  tabs: [
                    Tab(text: "To Me"),
                    Tab(text: "From Me"),
                  ],
                ),
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: TabBarView(children: [ToMeListSection(), ToMeListSection()]),
          ),
        ),
      ),
    );
  }
}
