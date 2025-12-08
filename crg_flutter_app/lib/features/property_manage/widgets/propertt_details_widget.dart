import 'package:flutter/material.dart';

import '../../../config/theme/colors.dart';
import '../../../config/theme/styles.dart';
import '../../../model/property_details_model.dart';
import '../mock_data/property_details_mock_data.dart';

class PropertyDetailsWidget extends StatefulWidget {
  const PropertyDetailsWidget({super.key});

  @override
  State<PropertyDetailsWidget> createState() => _PropertyDetailsWidgetState();
}

class _PropertyDetailsWidgetState extends State<PropertyDetailsWidget> {
  @override
  Widget build(BuildContext context) {
    PropertyDetails? propertyDetails;
    Future<void> loadData() async {
      final data = await DataClass().fetchMockUser();
      setState(() {
        propertyDetails = data;
      });
    }
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Property ID:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                //propertyDetails?.status ?? "N/A",
                propertyDetails?.propertyId?.toString()??"",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Status:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.status??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Location:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.location??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Property Type:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.propertyType??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Rental Rate:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.rentalRate??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Rental Deposit Amount:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.rentalDepositAmount??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Late Fee Amount:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.lateFeeAmount??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Property Build:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.propertyBuild??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Property Type:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.propertyType??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Property Style:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.propertyStyle??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Area:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.area??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Beds:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.beds.toString()??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Baths:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.baths.toString()??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Parking Facility:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.parkingFacility??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Late Fee Amount:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.lateFeeAmount??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Heating/Air Conditions:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.heatingAirCondition??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Pets Allowed:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.petsAllowed??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
          SizedBox(height:  12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Currently Leased:",
                style: Styles().caption1TextRegular(
                  AppColors.grey1Color,
                ),
              ),
              Text(
                propertyDetails?.currentlyLeased??"N/A",
                style: Styles().caption1TextRegular(
                  AppColors.mainBlackColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
