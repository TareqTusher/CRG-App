import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/features/property_manage/providers/property_manage/property_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PropertyManagePage extends ConsumerWidget {
  const PropertyManagePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertyState = ref.watch(propertyManageProvider);

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            isCenterTitle: true,
            title: Strings.propertyManage,
            action: [
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: IconButton(
                  onPressed: () {
                   router.push(Routes.addProperty);
                  },
                  icon: Icon(CRGIcon1.add, size: 20, color: AppColors.grey1Color),
                ),
              ),
            ],
            onBack: () => router.push(Routes.homePage),
          ),
        ),
        body: ListView.separated(
          itemCount: propertyState.properties?.length ?? 0,
          padding: EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final property = propertyState.properties?[index];
            return CustomContainer(
              onTap: () => router.push(Routes.propertyDetails),
              title: property!.name.toString(),
              subTitle: property!.address.toString(),
              status: property.status,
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
