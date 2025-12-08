import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/styles.dart';
import '../../../model/property_details_model.dart';
import '../mock_data/property_details_mock_data.dart';

class PropertyDetailsSection extends StatefulWidget {
  const PropertyDetailsSection({super.key});

  @override
  State<PropertyDetailsSection> createState() => _PropertyDetailsSectionState();
}

class _PropertyDetailsSectionState extends State<PropertyDetailsSection> {
  PropertyDetails? propertyDetails;
  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await DataClass().fetchMockUser();
    setState(() {
      propertyDetails = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          CommonRowInfo(label: "Property ID", value: propertyDetails?.propertyId.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Status", value: propertyDetails?.status.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Location", value: propertyDetails?.location ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Property Type", value: propertyDetails?.propertyType ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Rental Rate", value: propertyDetails?.rentalRate.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Rental Deposit Amount", value: propertyDetails?.rentalDepositAmount.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Late Fee Amount", value: propertyDetails?.lateFeeAmount.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Property Build:", value: propertyDetails?.propertyBuild.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Property Type:", value: propertyDetails?.propertyType.toString() ?? "N/A"),

          SizedBox(height: 12),

          CommonRowInfo(label: "Property Style:", value: propertyDetails?.propertyStyle.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Area:", value: propertyDetails?.area.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Beds:", value: propertyDetails?.beds.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Baths:", value: propertyDetails?.baths.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Parking Facility:", value: propertyDetails?.parkingFacility.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Late Fee Amount:", value: propertyDetails?.lateFeeAmount.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Heating/Air Conditions:", value: propertyDetails?.heatingAirCondition.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Pets Allowed:", value: propertyDetails?.petsAllowed.toString() ?? "N/A"),

          SizedBox(height: 12),
          CommonRowInfo(label: "Currently Leased:", value: propertyDetails?.currentlyLeased.toString() ?? "N/A"),
        ],
      ),
    );
  }
}
