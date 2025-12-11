import 'package:crg_flutter_app/model/property_manage/property_details_model.dart';

class PropertyDetailsState {
  final PropertyDetails? propertyDetails;
  final int? currentIndex;

  PropertyDetailsState({this.propertyDetails,this.currentIndex});

  PropertyDetailsState copyWith({PropertyDetails? propertyDetails,int?currentIndex}) {
    return PropertyDetailsState(propertyDetails: propertyDetails ?? this.propertyDetails,
    
    currentIndex: currentIndex ?? this. currentIndex);
  }
}
