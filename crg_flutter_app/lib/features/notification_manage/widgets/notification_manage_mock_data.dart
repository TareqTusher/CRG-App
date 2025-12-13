import 'package:crg_flutter_app/model/notification_manage/notification_manage_model.dart';

const notificationManageMockData = [
  {
    "id": 1,
    "issue": "Electricity Problem",
    "propertyName": "Property House of Huston",
    "userImage": "https://i.pravatar.cc/150?img=1",
    "hasNotification": true,
  },
  {
    "id": 2,
    "issue": "Electricity Problem",
    "propertyName": "Property House of Huston",
    "userImage": "https://i.pravatar.cc/150?img=2",
    "hasNotification": true,
  },
  {
    "id": 3,
    "issue": "Electricity Problem",
    "propertyName": "Property House of Huston",
    "userImage": "https://i.pravatar.cc/150?img=3",
    "hasNotification": true,
  },
  {
    "id": 4,
    "issue": "Electricity Problem",
    "propertyName": "Property House of Huston",
    "userImage": "https://i.pravatar.cc/150?img=4",
    "hasNotification": false,
  },
  {
    "id": 5,
    "issue": "Electricity Problem",
    "propertyName": "Property House of Huston",
    "userImage": "https://i.pravatar.cc/150?img=5",
    "hasNotification": false,
  },
  {
    "id": 6,
    "issue": "Electricity Problem",
    "propertyName": "Property House of Huston",
    "userImage": "https://i.pravatar.cc/150?img=6",
    "hasNotification": false,
  },
  {"id": 7, "issue": "Plumbing Problem", "propertyName": "Heaven Villa Houston", "userImage": "https://i.pravatar.cc/150?img=7", "hasNotification": true},
  {"id": 8, "issue": "Water Leakage", "propertyName": "Sunset Apartments Dhaka", "userImage": "https://i.pravatar.cc/150?img=8", "hasNotification": false},
  {"id": 9, "issue": "AC Not Working", "propertyName": "Green Valley Residence", "userImage": "https://i.pravatar.cc/150?img=9", "hasNotification": true},
  {"id": 10, "issue": "Door Lock Issue", "propertyName": "Royal Garden Estate", "userImage": "https://i.pravatar.cc/150?img=10", "hasNotification": false},
];


class NotificationManageData {
  Future<List<NotificationManageModel>> fetchMockUser() async {
    List<dynamic> categoryData = notificationManageMockData;
    List<NotificationManageModel> categoryList = categoryData.map((category) => NotificationManageModel.fromJson(category as Map<String, dynamic>)).toList();
    return categoryList;
  }
}