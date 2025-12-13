import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/rent_manage/rent_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RentDetailsInformationSection extends ConsumerWidget {
  const RentDetailsInformationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rentManageState = ref.watch(rentManageProvider);
    final rentDetails = rentManageState.detailsModel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonRowInfo(label: "Property Id", value: rentDetails?.propertyId.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Status", value: rentDetails?.status ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Location", value: rentDetails?.location ?? "N/A"),

        Constants.h12sizedBox,
        CommonRowInfo(label: "Property Type", value: rentDetails?.propertyType.toString() ?? "N/A"),
        Constants.h12sizedBox,

        CommonRowInfo(label: "Rental Rate", value: rentDetails?.rentalRate.toString() ?? "N/A"),
        Constants.h12sizedBox,

        CommonRowInfo(label: "rental Deposit Amount", value: rentDetails?.propertyId.toString() ?? "N/A"),

        Constants.h12sizedBox,
        CommonRowInfo(label: "Late Fee Amount", value: rentDetails?.lateFeeAmount.toString() ?? "N/A"),
        Constants.h12sizedBox,

        CommonRowInfo(label: "Property Build", value: rentDetails?.propertyBuild.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Property Type", value: rentDetails?.propertyType ?? "N/A"),
        Constants.h12sizedBox,

        CommonRowInfo(label: "Property Style", value: rentDetails?.propertyStyle ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Area", value: rentDetails?.area.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Beds", value: rentDetails?.beds.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Baths", value: rentDetails?.baths.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Parking Facility", value: rentDetails?.parkingFacility.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Heating/Air Condition", value: rentDetails?.heatingAirCondition.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Pets Allowed", value: rentDetails?.petsAllowed.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Currently Leased", value: rentDetails?.currentlyLeased.toString() ?? "N/A"),
      ],
    );
  }
}
