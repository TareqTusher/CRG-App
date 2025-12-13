import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/bottom_nav_bar.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/features/property_manage/providers/rent_manage/rent_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RentManageListPage extends ConsumerWidget {
  const RentManageListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rentManageState = ref.watch(rentManageProvider);

    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: CustomBottomNavBar(selectedIndex: 1),
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            isCenterTitle: true,
            title: Strings.rentList,
            action: [
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: IconButton(
                  onPressed: () {
                    router.push(Routes.rentAddNewPayment);
                  },
                  icon: Icon(CRGIcon1.add, size: 20, color: AppColors.grey1Color),
                ),
              ),
            ],
          ),
        ),
        body: ListView.separated(
          itemCount: rentManageState.rentListModel?.length ?? 0,
          padding: EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final rentList = rentManageState.rentListModel?[index];
            return CustomContainer(
              onTap: () => router.push(Routes.rentMangeDetails),
              title: rentList!.propertyName.toString(),
              subTitle: rentList.date.toString(),
              status: rentList.status,
              images: 'assets/images/house2.jpg',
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
