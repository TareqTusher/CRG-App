import 'package:crg_flutter_app/model/property_manage/property_manage_model.dart';

const profileManageMockDataList = [
  {"id": 1, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "Available", "image": "property_image_url_1"},
  {"id": 2, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_2"},
  {"id": 3, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "Available", "image": "property_image_url_3"},
  {"id": 4, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_4"},
  {"id": 5, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_5"},
  {"id": 6, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_6"},
  {"id": 7, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_7"},
  {"id": 8, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_8"},
  {"id": 8, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_8"},
  {"id": 8, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_8"},
  {"id": 8, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_8"},
  {"id": 8, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_8"},
  {"id": 8, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_8"},
  {"id": 8, "name": "Heaven Villa Houston", "address": "20/4, Pallabi, Mirpur-12", "status": "On Lease", "image": "property_image_url_8"},
];

class MockData {
  Future<List<PropertyManageModel>> fetchMockUser() async {
    List<dynamic> categoryData = profileManageMockDataList;
    List<PropertyManageModel> categoryList = categoryData.map((category) => PropertyManageModel.fromJson(category as Map<String, dynamic>)).toList();
    return categoryList;
  }
}
