import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/image_carousel.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/properties_desc_widget.dart';
import 'package:crg_flutter_app/features/service_request/screens/service_request_list_page.dart';
import 'package:flutter/material.dart';
import '../widgets/property_details_widget.dart';

class PropertyDetailsPage extends StatefulWidget {
  const PropertyDetailsPage({super.key});

  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {
  final int currentIndex = 0;
  int currentPage = 0;
  bool isMenuOpen = false;
  final PageController _pageController = PageController(initialPage: 0);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void toggleMenu() {
    setState(() {
      isMenuOpen = !isMenuOpen;
    });
  }

  void closeMenu() {
    setState(() {
      isMenuOpen = false;
    });
  }


 

  List<String> menuItems = ["Rent Payment History", "Lease History", "Application History", "Service History", "Notification History"];

  List<String> propertyImages = ["assets/images/house2.jpg", "assets/images/house2.jpg", "assets/images/house2.jpg", "assets/images/house2.jpg"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey2Color,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Constants.appBarSize),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: CustomAppBar(
            backgroundColor: AppColors.grey2Color,
            title: Strings.details,
            onBack: () {
              router.push("/propertyManage");
            },
            action: [
              InkWell(
                onTap: () {
                  router.push("/editDetails");
                },
                child: Icon(CRGIcon1.edit, size: 20, color: AppColors.grey1Color),
              ),
              Constants.w20sizedBox,
              InkWell(
                onTap: toggleMenu,
                child: Icon(CRGIcon1.more, size: 20, color: AppColors.grey1Color),
              ),
            ],
          ),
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

          if (isMenuOpen)
            InkWell(
              onTap: closeMenu,
              child: Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {},
                  child: Container(
                    width: 200,
                    height: 280,
                    decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      children: menuItems.asMap().entries.map((item) {
                        int index = item.key;
                        String value = item.value;

                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            InkWell(
                              onTap: () {
                                if (index == 1) {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => ServiceRequestListPage()));
                                }
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                child: InkWell(
                                  onTap: () {
                                    if (currentIndex == 2) {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => ServiceRequestListPage()));
                                    }
                                  },
                                  child: Text(value, style: Styles().smallBodyTextBold(AppColors.mainBlackColor)),
                                ),
                              ),
                            ),
                            if (item != menuItems.last) Divider(height: 1, color: AppColors.grey3Color, thickness: 1),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
