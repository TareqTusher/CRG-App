import 'package:crg_flutter_app/model/application_manage/application_manage_model.dart';
import 'package:flutter/material.dart';

const applicationManageMockData = [
  {"id": 1, "userName": "Shohag Noor", "propertyName": "Property House of Huston", "userImage": "https://i.pravatar.cc/150?img=1"},
  {"id": 2, "userName": "Ayesha Rahman", "propertyName": "Heaven Villa Houston","icons":Icons.circle, "userImage": "https://i.pravatar.cc/150?img=5"},
  {"id": 3, "userName": "Rakib Hasan", "propertyName": "Sunset Apartments Dhaka", "userImage": "https://i.pravatar.cc/150?img=12"},
  {"id": 4, "userName": "Farida Khatun", "propertyName": "Green Valley Residence", "userImage": "https://i.pravatar.cc/150?img=20"},
  {"id": 5, "userName": "Tanvir Ahmed", "propertyName": "Ocean View Apartments","icons":Icons.circle, "userImage": "https://i.pravatar.cc/150?img=33"},
  {"id": 6, "userName": "Nusrat Jahan", "propertyName": "Royal Garden Estate", "userImage": "https://i.pravatar.cc/150?img=9"},
  {"id": 7, "userName": "Kamal Uddin", "propertyName": "City Center Plaza", "userImage": "https://i.pravatar.cc/150?img=15"},
  {"id": 8, "userName": "Sabrina Islam", "propertyName": "Mirpur Luxury Flat", "userImage": "https://i.pravatar.cc/150?img=47"},
  {"id": 9, "userName": "Rahim Khan", "propertyName": "Dhanmondi Lake View", "userImage": "https://i.pravatar.cc/150?img=68"},
  {"id": 10, "userName": "Lamia Sultana", "propertyName": "Uttara Modern Home", "userImage": "https://i.pravatar.cc/150?img=23"},
];
class ApplicationManageData {
  Future<List<ApplicationManageModel>> fetchMockUser() async {
    List<dynamic> categoryData = applicationManageMockData;
    List<ApplicationManageModel> categoryList = categoryData.map((category) => ApplicationManageModel.fromJson(category as Map<String, dynamic>)).toList();
    return categoryList;
  }
}