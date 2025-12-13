import 'package:crg_flutter_app/features/notification_manage/widgets/notification_manage_mock_data.dart';
import 'package:crg_flutter_app/features/property_manage/providers/notification_manage/notofication_manage.state.dart';

import 'package:flutter_riverpod/legacy.dart';

class PropertyNotifier extends StateNotifier<NotificationManageState> {
  PropertyNotifier() : super(NotificationManageState()) {
    fetchData();
    fetchNotificationDetailsData();
  }

  Future<void> fetchData() async {
    final data = await NotificationManageData().fetchMockUser();
    state = state.copyWith(notificationModel: data);
  }

  Future<void> fetchNotificationDetailsData() async {
    final data = await NotificationManageData().fetchMockUser();
    state = state.copyWith(notificationModel: data);
  }
}

final notificationManageProvider = StateNotifierProvider<PropertyNotifier, NotificationManageState>((ref) {
  return PropertyNotifier();
});
