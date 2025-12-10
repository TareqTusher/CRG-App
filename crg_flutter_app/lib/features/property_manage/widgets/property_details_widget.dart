import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/property_details/property_details_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PropertyDetailsSection extends ConsumerWidget {
  const PropertyDetailsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertyDetailsState = ref.watch(propertyDetailsProvider);

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          CommonRowInfo(label: "Property ID", value: propertyDetailsState.propertyDetails?.propertyId.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Status", value: propertyDetailsState.propertyDetails?.status.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Location", value: propertyDetailsState.propertyDetails?.location ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Property Type", value: propertyDetailsState.propertyDetails?.propertyType ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Rental Rate", value: propertyDetailsState.propertyDetails?.rentalRate.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Rental Deposit Amount", value: propertyDetailsState.propertyDetails?.rentalDepositAmount.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Late Fee Amount", value: propertyDetailsState.propertyDetails?.lateFeeAmount.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Property Build:", value: propertyDetailsState.propertyDetails?.propertyBuild.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Property Type:", value: propertyDetailsState.propertyDetails?.propertyType.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Property Style:", value: propertyDetailsState.propertyDetails?.propertyStyle.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Area:", value: propertyDetailsState.propertyDetails?.area.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Beds:", value: propertyDetailsState.propertyDetails?.beds.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Baths:", value: propertyDetailsState.propertyDetails?.baths.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Parking Facility:", value: propertyDetailsState.propertyDetails?.parkingFacility.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Late Fee Amount:", value: propertyDetailsState.propertyDetails?.lateFeeAmount.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Heating/Air Conditions:", value: propertyDetailsState.propertyDetails?.heatingAirCondition.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Pets Allowed:", value: propertyDetailsState.propertyDetails?.petsAllowed.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Currently Leased:", value: propertyDetailsState.propertyDetails?.currentlyLeased.toString() ?? "N/A"),
        ],
      ),
    );
  }
}
