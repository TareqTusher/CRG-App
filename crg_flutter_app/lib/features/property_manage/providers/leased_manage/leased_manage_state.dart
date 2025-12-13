import 'package:crg_flutter_app/model/leased_property/leased_property_details_model.dart';
import 'package:crg_flutter_app/model/leased_property/leased_property_model.dart';

class LeasedManageState {
  final List<LeasedPropertyModel>? leasedPropertyModel;
  final LeasedDetailsModel?leasedDetailsModel;

  LeasedManageState({this.leasedPropertyModel,this.leasedDetailsModel});

  LeasedManageState copyWith({List<LeasedPropertyModel>? leasedPropertyModel, LeasedDetailsModel?leasedDetailsModel}) {
    return LeasedManageState(leasedPropertyModel: leasedPropertyModel ?? this.leasedPropertyModel,leasedDetailsModel: leasedDetailsModel??this.leasedDetailsModel);
  }
}
