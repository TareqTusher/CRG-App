import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/property_manage/providers/property_details/property_details_notifier.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/edit_property_widget.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/edit_rental_widget.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/edit_upload_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_breadcrumb/flutter_breadcrumb.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ignore: must_be_immutable
class PropertyEditDetailsPage extends ConsumerWidget {
  PropertyEditDetailsPage({Key? key}) : super(key: key);

  int currentIndex = 0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertyDetailsNotifier = ref.read(propertyDetailsProvider.notifier);
    final propertyDetailsState = ref.watch(propertyDetailsProvider);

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
            title: Strings.editDetails,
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
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 16,
                          fontWeight: propertyDetailsState.currentIndex == 0 ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                    
                        propertyDetailsNotifier.setIndex(0);
                      },
                    ),
                    BreadCrumbItem(
                      content: Text(
                        'Rental',
                        style: TextStyle(
                          color: propertyDetailsState.currentIndex == 1 || propertyDetailsState.currentIndex == 2
                              ? AppColors.primaryColor
                              : AppColors.grey1Color,
                          fontSize: 16,
                          fontWeight: propertyDetailsState.currentIndex == 1 ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        propertyDetailsNotifier.setIndex(1);
                      },
                    ),
                    BreadCrumbItem(
                      content: Text(
                        'Upload Image',
                        style: TextStyle(
                          color: propertyDetailsState.currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color,
                          fontSize: 16,
                          fontWeight: propertyDetailsState.currentIndex == 2 ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        propertyDetailsNotifier.setIndex(2);
                      },
                    ),
                  ],
                  divider: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.chevron_right,
                      size: 20,
                      color: propertyDetailsState.currentIndex == 1 || propertyDetailsState.currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color,
                    ),
                  ),
                ),
                Constants.h30sizedBox,

                if (propertyDetailsState.currentIndex == 0) PropertyWidget(),
                if (propertyDetailsState.currentIndex == 1) RentalWidget(),
                if (propertyDetailsState.currentIndex == 2) UploadImageWidget(),
              ],
            ),
          ),
        ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20),
          child: SizedBox(
            width: 190,
            child: CustomElevatedButton(
              buttonHeight: 48,
              buttonWidth: 190,
              onPressed: () {
                if (propertyDetailsState.currentIndex == 2) return router.push(Routes.propertyDetails);
              },
              buttonText: propertyDetailsState.currentIndex == 0 || propertyDetailsState.currentIndex == 1 ? Strings.next : Strings.submit,
            ),
          ),
        ),
      ),
    );
  }
}
