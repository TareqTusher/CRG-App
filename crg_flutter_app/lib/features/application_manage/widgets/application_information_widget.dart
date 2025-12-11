import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/application_details_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApplicationDetailsWidget extends ConsumerWidget {
  const ApplicationDetailsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertyDetailsState = ref.watch(applicationDetailsProvider);
    final applicationDetails = propertyDetailsState.applicationDetailsModel;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          CommonRowInfo(label: "First name", value: applicationDetails?.firstName ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Last name", value: applicationDetails?.lastName ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Email", value: applicationDetails?.email ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Phone Number", value: applicationDetails?.phoneNumber ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Social Security Number", value: applicationDetails?.socialSecurityNumber ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Driving Licence", value: applicationDetails?.drivingLicence ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Date of Birth", value: applicationDetails?.dateOfBirth.toString() ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Expected Moving date", value: applicationDetails?.expectedMovingDate.toString() ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Property name", value: applicationDetails?.propertyName ?? "N/A"),

          Constants.h12sizedBox,
        ],
      ),
    );
  }
}
