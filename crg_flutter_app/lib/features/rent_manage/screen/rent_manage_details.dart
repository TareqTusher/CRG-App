import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';

import 'package:crg_flutter_app/features/property_manage/widgets/image_carousel.dart';
import 'package:crg_flutter_app/features/rent_manage/widgets/property-details_section.dart';
import 'package:crg_flutter_app/features/rent_manage/widgets/rent_details_information.section.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class RentDetailsManageDetailsPage extends StatelessWidget {
  RentDetailsManageDetailsPage({super.key});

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
            leftBackButton: () => router.push(Routes.rentDetails),
            onBack: () {
              router.push(Routes.propertyManage);
            },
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
                    ImageCarousel(),
                    Constants.h16sizedBox,
                    RentDetailsInformationSection(),
                    Constants.h16sizedBox,
                    PropertyDescription(),
                    Constants.h24sizedBox,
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
