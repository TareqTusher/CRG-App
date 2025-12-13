import 'package:crg_flutter_app/model/notification_manage/notification_details_model.dart';

const notificationDetailsMockData = {
  "leasedId": 12,
  "propertyId": 11,
  "creatingDate": "21/07/2022",
  "creatingTime": "08:11",
  "userName": "Demo User",
  "active": "Active",
  "status": "Unseen",
};

class NotificationDetailsData {
  Future<NotificationDetailsModel> fetchMockUser() async {
    return NotificationDetailsModel.fromJson(notificationDetailsMockData);
  }
}
