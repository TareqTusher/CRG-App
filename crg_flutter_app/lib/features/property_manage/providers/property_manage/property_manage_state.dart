import 'package:crg_flutter_app/model/property_manage/property_manage_model.dart';

class PropertyState {
  final List<PropertyManageModel>? properties;
  final int currentIndex;

  PropertyState({this.properties,this.currentIndex=0});

  PropertyState copyWith({List<PropertyManageModel>? properties,int? currentIndex}) {
    return PropertyState(properties: properties ?? this.properties,currentIndex: currentIndex??this.currentIndex);
  }
}
