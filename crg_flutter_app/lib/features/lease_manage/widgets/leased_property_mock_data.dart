import 'package:crg_flutter_app/model/leased_property/leased_property_model.dart';

const leasedPropertyMockData = [
  {
    "id": 1,
    "propertyName": "Heaven Villa Houston",
    "tenantName": "Shohag Noor",
    "propertyImage": "https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=400",
  },
  {
    "id": 2,
    "propertyName": "Sunset Apartments Dhaka",
    "tenantName": "Ayesha Rahman",
    "propertyImage": "https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=400",
  },
  {
    "id": 3,
    "propertyName": "Green Valley Residence",
    "tenantName": "Rakib Hasan",
    "propertyImage": "https://images.unsplash.com/photo-1572120360610-d971b9d7767c?w=400",
  },
  {
    "id": 4,
    "propertyName": "Ocean View Apartments",
    "tenantName": "Farida Khatun",
    "propertyImage": "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=400",
  },
  {
    "id": 5,
    "propertyName": "Royal Garden Estate",
    "tenantName": "Tanvir Ahmed",
    "propertyImage": "https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=400",
  },
  {
    "id": 6,
    "propertyName": "City Center Plaza",
    "tenantName": "Nusrat Jahan",
    "propertyImage": "https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=400",
  },
  {
    "id": 7,
    "propertyName": "Mirpur Luxury Flat",
    "tenantName": "Kamal Uddin",
    "propertyImage": "https://images.unsplash.com/photo-1605276374104-dee2a0ed3cd6?w=400",
  },
  {
    "id": 8,
    "propertyName": "Dhanmondi Lake View",
    "tenantName": "Sabrina Islam",
    "propertyImage": "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=400",
  },
  {
    "id": 9,
    "propertyName": "Uttara Modern Home",
    "tenantName": "Rahim Khan",
    "propertyImage": "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=400",
  },
  {
    "id": 10,
    "propertyName": "Gulshan Residence",
    "tenantName": "Lamia Sultana",
    "propertyImage": "https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=400",
  },
];
class LeasedPropertyData {
  Future<List<LeasedPropertyModel>> fetchMockUser() async {
    List<dynamic> categoryData = leasedPropertyMockData;
    List<LeasedPropertyModel> categoryList = categoryData.map((category) => LeasedPropertyModel.fromJson(category as Map<String, dynamic>)).toList();
    return categoryList;
  }
}