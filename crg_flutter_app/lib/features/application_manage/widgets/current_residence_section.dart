import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_information.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/personal_information_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurrentResidenceSection extends ConsumerWidget {
  const CurrentResidenceSection({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final personalInfoState = ref.watch(personalInformationProvider);
    final currentResidence = personalInfoState.personalInformationModel?.currentResidence;
    return CommonInformation(
                  title: Strings.currentResidence,
                  list1: [
                    CommonRowInfo(label: "Street Address", value: currentResidence?.streetAddress ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "City", value: currentResidence?.city ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "State", value: currentResidence?.state ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Zip Code", value: currentResidence?.zipCode ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Landlord", value: currentResidence?.landlord ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Landlord Phone Number", value: currentResidence?.landlordPhoneNumber ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Landlord State", value: currentResidence?.landlordState ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Landlord's area Zip Code", value: currentResidence?.landlordZipCode ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Reason for Vacating", value: currentResidence?.reasonForVacating ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Have you give legal notice to vacate?", value: currentResidence?.haveYouGiveLegalNoticeToVacate ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Status of current residence", value: currentResidence?.statusOfCurrentResidence ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Move in Data", value: currentResidence?.moveInDate.toString() ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Move out Data", value: currentResidence?.moveOutDate.toString() ?? "N/A"),
                    Constants.h12sizedBox,
                    CommonRowInfo(label: "Monthly Rent", value: currentResidence?.monthlyRent.toString() ?? "N/A"),
                    Constants.h12sizedBox,
                  ],
                );
  }
}