import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_information.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/personal_information_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EmergencyContactSection extends ConsumerWidget {
  const EmergencyContactSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final personalInfoState = ref.watch(personalInformationProvider);
    final emergencyContact = personalInfoState.personalInformationModel?.emergencyContact;
    return CommonInformation(
      title: Strings.currentEmployee,
      list1: [
        CommonRowInfo(label: "Name", value: emergencyContact?.name ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Relation", value: emergencyContact?.relation ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Address", value: emergencyContact?.address ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Phone Number", value: emergencyContact?.phoneNumber ?? "N/A"),
      ],
    );
  }
}
