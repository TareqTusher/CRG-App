import 'package:crg_flutter_app/model/notification_manage/from_me_model.dart';

const fromMeMockData=[
    {
      "id": 7,
      "receiverName": "Kamal Uddin",
      "receiverImage": "https://i.pravatar.cc/150?img=15",
      "subject": "Plumbing Issue Resolved",
      "propertyName": "Heaven Villa Houston",
      "isRead": true,
      "timestamp": "2022-07-13T15:30:00"
    },
    {
      "id": 8,
      "receiverName": "Sabrina Islam",
      "receiverImage": "https://i.pravatar.cc/150?img=47",
      "subject": "Maintenance Schedule",
      "propertyName": "Sunset Apartments Dhaka",
      "isRead": true,
      "timestamp": "2022-07-13T12:45:00"
    },
    {
      "id": 9,
      "receiverName": "Rahim Khan",
      "receiverImage": "https://i.pravatar.cc/150?img=68",
      "subject": "Rent Payment Reminder",
      "propertyName": "Green Valley Residence",
      "isRead": false,
      "timestamp": "2022-07-13T10:20:00"
    },
    {
      "id": 10,
      "receiverName": "Lamia Sultana",
      "receiverImage": "https://i.pravatar.cc/150?img=23",
      "subject": "Lease Renewal Notice",
      "propertyName": "Royal Garden Estate",
      "isRead": true,
      "timestamp": "2022-07-12T17:00:00"
    }
  ];

  class FromMeData {
  Future<List<FromMeDetailsModel>> fetchMockUser() async {
    List<dynamic> categoryData = fromMeMockData;
    List<FromMeDetailsModel> categoryList = categoryData.map((category) => FromMeDetailsModel.fromJson(category as Map<String, dynamic>)).toList();
    return categoryList;
  }
}