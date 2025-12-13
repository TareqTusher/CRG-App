import 'package:crg_flutter_app/model/notification_manage/notification_details_model.dart';
import 'package:crg_flutter_app/model/notification_manage/notification_manage_model.dart';

class NotificationManageState {
  final List<NotificationManageModel>? notificationModel;
  final NotificationDetailsModel? notificationDetailsModel;

  NotificationManageState({this.notificationModel,this.notificationDetailsModel});

  NotificationManageState copyWith({List<NotificationManageModel>? notificationModel,NotificationDetailsModel? notificationDetailsModel}) {
    return NotificationManageState(notificationModel: notificationModel ?? this.notificationModel,notificationDetailsModel: notificationDetailsModel??this.notificationDetailsModel);
  }
}
