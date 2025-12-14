import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/features/property_manage/providers/notification_manage/notification_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ToMeListSection extends ConsumerWidget {
  const ToMeListSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationManageState = ref.watch(notificationManageProvider);
    return ListView.separated(
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final fromMeData = notificationManageState.fromMeDetailsModel?[index];

        return CustomContainer(
          title: fromMeData?.propertyName ?? toString(),
          subTitle: fromMeData?.propertyName ?? "",
          images: "assets/images/house2.jpg",
          onTap: () => router.push(Routes.fromMeNotificationDetails),
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 12);
      },
      itemCount: notificationManageState.fromMeDetailsModel?.length ?? 0,
    );
  }
}
