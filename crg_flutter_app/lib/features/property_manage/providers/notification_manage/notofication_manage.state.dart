import 'package:crg_flutter_app/model/notification_manage/from_me_model.dart';
import 'package:crg_flutter_app/model/notification_manage/notification_details_model.dart';
import 'package:crg_flutter_app/model/notification_manage/notification_manage_model.dart';

class NotificationManageState {
  final List<NotificationManageModel>? notificationModel;
  final NotificationDetailsModel? notificationDetailsModel;
  final List<FromMeDetailsModel>?fromMeDetailsModel;

  NotificationManageState({this.notificationModel,this.notificationDetailsModel,this.fromMeDetailsModel});

  NotificationManageState copyWith({List<NotificationManageModel>? notificationModel,NotificationDetailsModel? notificationDetailsModel,List<FromMeDetailsModel>?fromMeDetailsModel}) {
    return NotificationManageState(notificationModel: notificationModel ?? this.notificationModel,notificationDetailsModel: notificationDetailsModel??this.notificationDetailsModel,fromMeDetailsModel: fromMeDetailsModel??this.fromMeDetailsModel);
  }
}
