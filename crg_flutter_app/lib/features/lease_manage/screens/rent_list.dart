import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/features/property_manage/providers/leased_manage/leased_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RentListPage extends ConsumerWidget {
  const RentListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final leasedPropertyState = ref.watch(leaseManageProvider);
    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            onBack: () {},
            leftBackButton: () => router.push(Routes.rentDetailst),
            title: Strings.rentList,
            action: [
              IconButton(
                onPressed: () {
                  router.push(Routes.addNewPayment);
                },
                icon: Icon(CRGIcon1.add, size: 20, color: AppColors.grey1Color),
              ),
            ],
          ),
        ),
        body: ListView.separated(
          itemCount: leasedPropertyState.leasedPropertyModel?.length ?? 0,
          padding: EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final leased = leasedPropertyState.leasedPropertyModel?[index];
            return CustomContainer(
              onTap: () => router.push(Routes.rentDetailst),
              title: leased!.propertyName.toString(),
              subTitle: leased.tenantName.toString(),
              //status: leased.status,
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
