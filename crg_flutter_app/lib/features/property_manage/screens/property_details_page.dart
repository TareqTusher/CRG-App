import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/properties_desc_widget.dart';
import 'package:crg_flutter_app/model/property_details_model.dart';
import 'package:flutter/material.dart';

class PropertyDetailsPage extends StatefulWidget {
  const PropertyDetailsPage({super.key});

  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {

  final int _currentPage = 0;
  bool isMenuOpen = false;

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

  @override
  Widget build(BuildContext context) {
    PropertyDetailsModel propertyDetailsModel = PropertyDetailsModel(
      propertyDetails: PropertyDetails(
        propertyId: "1",
        status: "Available",
        location: "Uttara Sector 7",
        propertyType: "single family",
        rentalRate: "10000 \$",
        rentalDepositAmount: "10000 \$",
        lateFeeAmount: "1000 \$",
        propertyBuild: "2018",
        propertyStyle: "flat",
        area: "25sq ft",
        beds: 4,
        baths: 4,
        parkingFacility: "Yes",
        heatingAirCondition: "Yes",
        petsAllowed: "Yes",
        currentlyLeased: "No",
      ),
    );

    final List<Map<String, String>> detailsList = [
      {"label": "Property ID:", "value": propertyDetailsModel.propertyDetails?.propertyId ?? ""},
      {"label": "Status:", "value": propertyDetailsModel.propertyDetails?.status ?? ""},
      {"label": "Location:", "value": propertyDetailsModel.propertyDetails?.location ?? ""},
      {"label": "Property Type:", "value": propertyDetailsModel.propertyDetails?.propertyType ?? ""},
      {"label": "Rental Rate:", "value": propertyDetailsModel.propertyDetails?.rentalRate ?? ""},
      {"label": "Rental Deposit Amount:", "value": propertyDetailsModel.propertyDetails?.rentalDepositAmount ?? ""},
      {"label": "Late Fee Amount:", "value": propertyDetailsModel.propertyDetails?.lateFeeAmount ?? ""},
      {"label": "Property Build:", "value": propertyDetailsModel.propertyDetails?.propertyBuild ?? ""},
      {"label": "Property Type:", "value": propertyDetailsModel.propertyDetails?.propertyType ?? ""},
      {"label": "Property Style:", "value": propertyDetailsModel.propertyDetails?.propertyStyle ?? ""},
      {"label": "Area:", "value": propertyDetailsModel.propertyDetails?.area ?? ""},
      {"label": "Beds:", "value": propertyDetailsModel.propertyDetails?.beds?.toString() ?? ""},
      {"label": "Baths:", "value": propertyDetailsModel.propertyDetails?.baths?.toString() ?? ""},
      {"label": "Parking Facility:", "value": propertyDetailsModel.propertyDetails?.parkingFacility ?? ""},
      {"label": "Heating/Air Condition:", "value": propertyDetailsModel.propertyDetails?.heatingAirCondition ?? ""},
      {"label": "Pets Allowed:", "value": propertyDetailsModel.propertyDetails?.petsAllowed ?? ""},
      {"label": "Currently Leased:", "value": propertyDetailsModel.propertyDetails?.currentlyLeased ?? ""},
    ];

    final List<String> menuItems = ["Rent Payment History", "Lease History", "Application History", "Service History", "Notification History"];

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
              Icon(CRGIcon1.edit, size: 20, color: AppColors.grey1Color),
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
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset("assets/images/house2.jpg", height: 200, width: double.infinity, fit: BoxFit.cover),
                    ),
                  ),
                  Constants.h12sizedBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      4,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: _currentPage == index ? AppColors.primaryColor : AppColors.grey4Color),
                      ),
                    ),
                  ),
                  Constants.h12sizedBox,
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: detailsList.length,
                      itemBuilder: (context, index) {
                        final item = detailsList[index];
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                           // Text(item["label"]!, style: Styles().caption1TextRegular(AppColors.grey1Color)),
                            //Text(
                            //   item["value"]!,
                            //   style: item["label"] != "Status:"
                            //       ? Styles().caption1TextRegular(AppColors.grey1Color)
                            //       : Styles().caption1TextRegular(AppColors.lightGreenColor),
                            // ),

Row()                          ],
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(height: 12);
                      },
                    ),
                  ),
                  Constants.h24sizedBox,
                  PropertiesDescWidget(),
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
            GestureDetector(
              onTap: closeMenu,
              child: Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 200,

                    decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: menuItems.map((item) {
                        return Column(
                          children: [
                            InkWell(
                              onTap: () {
                                closeMenu();
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                child: Text(item, style: Styles().smallBodyTextBold(AppColors.mainBlackColor)),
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
