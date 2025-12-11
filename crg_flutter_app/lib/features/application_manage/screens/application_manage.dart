import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/bottom_nav_bar.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/application_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApplicationManage extends ConsumerWidget {
  const ApplicationManage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final applicationManageState = ref.watch(applicationManageProvider);
    return SafeArea(
      top: false,
      child: Scaffold(
        bottomNavigationBar: CustomBottomNavBar(selectedIndex: 2),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(onBack: () => Routes.homePage, title: Strings.applicationManage),
        ),
        body: ListView.separated(
          itemCount: applicationManageState.applicationModel?.length ?? 0,
          padding: EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final property = applicationManageState.applicationModel?[index];
            return CustomContainer(
              onTap: () => router.push(Routes.applicationDetails),
              title: property!.userName.toString(),
              subTitle: property.propertyName.toString(),
              images: 'assets/images/house2.jpg',
              icons: property.icons,
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 12);
          },
        ),
      ),
    );
  }
}
