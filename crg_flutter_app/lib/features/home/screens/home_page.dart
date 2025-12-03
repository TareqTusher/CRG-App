import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/bottom_nav_bar.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/features/home/widgets/application_request_section.dart';
import 'package:crg_flutter_app/features/home/widgets/property_section_widget.dart';
import 'package:crg_flutter_app/features/home/widgets/service_request_section.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(Strings.welcome, style: Styles().h1SemiBold(AppColors.mainBlackColor)),
                Constants.h40sizedBox,
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.grey3Color),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(Strings.searchType), Icon(Icons.search)]),
                  ),
                ),
                Constants.h24sizedBox,
                PropertySectionWidget(),
                Constants.h24sizedBox,
                ServiceRequestSection(),
                Constants.h24sizedBox,
                ApplicationRequestSection(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: CustomBottomNavBar(selectedIndex: 0),
      ),
    );
  }
}
