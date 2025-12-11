import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/image_carousel.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/pop_up_menu_items.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/properties_desc_widget.dart';
import 'package:flutter/material.dart';
import '../widgets/property_details_widget.dart';

// ignore: must_be_immutable
class PropertyDetailsPage extends StatelessWidget {
  PropertyDetailsPage({super.key});

  final int currentIndex = 0;

  int currentPage = 0;

  bool isMenuOpen = false;

  List<String> propertyImages = ["assets/images/house2.jpg", "assets/images/house2.jpg", "assets/images/house2.jpg", "assets/images/house2.jpg"];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            backgroundColor: AppColors.grey2Color,
            title: Strings.details,
            onBack: () {
              router.push(Routes.propertyManage);
            },
            action: [
              IconButton(
                constraints: const BoxConstraints(),

                splashRadius: 5,
                onPressed: () => router.push(Routes.editDetails),
                icon: Icon(CRGIcon1.edit, size: 20, color: AppColors.grey1Color),
              ),

              PopupMenuButton(
                position: PopupMenuPosition.under,
                iconColor: AppColors.grey1Color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                icon: Icon(CRGIcon1.more),
                borderRadius: BorderRadius.circular(8),
                elevation: 2,
                enabled: true,
                iconSize: 20,
                itemBuilder: (context) => <PopupMenuEntry<int>>[
                  PopupMenuItem<int>(value: 0, child: PopUpMenuItems(text: Strings.rentPaymentHistory)),
                  PopupMenuDivider(),

                  PopupMenuItem<int>(
                    value: 1,
                    child: PopUpMenuItems(text: Strings.leaseHistory),
                    onTap: () => router.push(Routes.leaseProperty),
                  ),
                  PopupMenuDivider(),

                  PopupMenuItem<int>(value: 2, child: PopUpMenuItems(text: Strings.applicationHistory)),
                  PopupMenuDivider(),

                  PopupMenuItem<int>(
                    value: 3,
                    onTap: () => router.push(Routes.serviceRequestPage),
                    child: PopUpMenuItems(text: Strings.serviceHistory),
                  ),
                  PopupMenuItem<int>(value: 4, child: PopUpMenuItems(text: Strings.notificationHistory)),
                ],
              ),
            ],
          ),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Constants.h24sizedBox,
                    ImageCarousel(),
                    Constants.h12sizedBox,
                    PropertyDetailsSection(),

                    Constants.h24sizedBox,
                    PropertiesDescriptionSection(),
                    Constants.h20sizedBox,
                    Center(
                      child: SizedBox(
                        width: 190,
                        height: 48,
                        child: Center(
                          child: CustomElevatedButton(onPressed: () {}, buttonText: "Delete", buttonColor: AppColors.redColor),
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
