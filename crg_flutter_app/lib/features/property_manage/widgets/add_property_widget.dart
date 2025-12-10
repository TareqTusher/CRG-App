import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/property_manage/providers/property_manage/property_manage_notifier.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/add_image_uplpad.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/add_rental_widget.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/edit_property_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_breadcrumb/flutter_breadcrumb.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ignore: must_be_immutable
class AddProperty extends ConsumerWidget {
  AddProperty({Key? key}) : super(key: key);

  int currentIndex = 0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertyManageNotifier = ref.read(propertyManageProvider.notifier);
    final propertyManageState = ref.watch(propertyManageProvider);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            backgroundColor: AppColors.grey2Color,
            onBack: () {

              router.push(Routes.propertyDetails);
            },
            title: Strings.addProperty,
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BreadCrumb(
                  items: <BreadCrumbItem>[
                    BreadCrumbItem(
                      content: Text(
                        'Property',
                        style: TextStyle(color: AppColors.primaryColor, fontSize: 16, fontWeight: propertyManageState.currentIndex == 0 ? FontWeight.w600 : FontWeight.w400),
                      ),
                      onTap: () {
                        // setState(() {
                        //   currentIndex = 0;
                        // });
                        propertyManageNotifier.setIndex(0);
                      },
                    ),
                    BreadCrumbItem(
                      content: Text(
                        'Rental',
                        style: TextStyle(
                          color: propertyManageState.currentIndex == 1 || propertyManageState.currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color,
                          fontSize: 16,
                          fontWeight: propertyManageState.currentIndex == 1 ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        propertyManageNotifier.setIndex(1);
                      },
                    ),
                    BreadCrumbItem(
                      content: Text(
                        'Upload Image',
                        style: TextStyle(
                          color: propertyManageState.currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color,
                          fontSize: 16,
                          fontWeight: propertyManageState.currentIndex == 2 ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        propertyManageNotifier.setIndex(2);
                      },
                    ),
                  ],
                  divider: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.chevron_right, size: 20, color: propertyManageState.currentIndex == 1 || propertyManageState.currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color),
                  ),
                ),
                Constants.h30sizedBox,

                if (propertyManageState.currentIndex == 0) PropertyWidget(),
                if (propertyManageState.currentIndex == 1) AddRental(),
                if (propertyManageState.currentIndex == 2) AddUploadImage(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(20.0),
          child: CustomElevatedButton(
            buttonHeight: 48,
            buttonWidth: 190,
            onPressed: () {
              if (currentIndex == 2) {
                return router.push(Routes.propertyManage);
              }
            },
            buttonText: propertyManageState.currentIndex == 0 || propertyManageState.currentIndex == 1 ? Strings.next : Strings.submit,
          ),
        ),
      ),
    );
  }
}
