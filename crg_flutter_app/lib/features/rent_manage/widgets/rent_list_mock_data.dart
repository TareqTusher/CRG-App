import 'package:crg_flutter_app/model/rent_manage/rent_list_model.dart';

const rentListMockData = [
  {
    "id": 1,
    "propertyName": "Heaven Villa Houston",
    "date": "21/07/2022",
    "status": "Due",
    "propertyImage": "https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=400",
  },
  {
    "id": 2,
    "propertyName": "Heaven Villa Houston",
    "date": "21/07/2022",
    "status": "",
    "propertyImage": "https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=400",
  },
  {
    "id": 3,
    "propertyName": "Heaven Villa Houston",
    "date": "21/07/2022",
    "status": "",
    "propertyImage": "https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=400",
  },
  {
    "id": 4,
    "propertyName": "Heaven Villa Houston",
    "date": "21/07/2022",
    "status": "Due",
    "propertyImage": "https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=400",
  },
];
class RentListData {
  Future<List<RentListModel>> fetchMockUser() async {
    List<dynamic> categoryData = rentListMockData;
    List<RentListModel> categoryList = categoryData.map((category) => RentListModel.fromJson(category as Map<String, dynamic>)).toList();
    return categoryList;
  }
}