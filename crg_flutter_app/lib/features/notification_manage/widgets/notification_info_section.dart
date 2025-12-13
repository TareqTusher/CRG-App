import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/core/widgets/utils/title.dart';
import 'package:crg_flutter_app/features/property_manage/providers/notification_manage/notification_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationInfoSection extends ConsumerWidget {
  const NotificationInfoSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationDetailsState = ref.watch(notificationManageProvider);
    final notificationDetailsData = notificationDetailsState.notificationDetailsModel;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTitle(titleText: Strings.notificationInfo),
          Constants.h16sizedBox,
          CommonRowInfo(label: "Leased ID", value: notificationDetailsData?.leasedId?.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Property ID", value: notificationDetailsData?.propertyId?.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Creating Date", value: notificationDetailsData?.creatingDate?.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Creating Time", value: notificationDetailsData?.creatingTime?.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "User Name", value: notificationDetailsData?.userName?.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Active", value: notificationDetailsData?.active?.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Status", value: notificationDetailsData?.status?.toString() ?? "N/A"),
          SizedBox(height: 12),
        ],
      ),
    );
  }
}
