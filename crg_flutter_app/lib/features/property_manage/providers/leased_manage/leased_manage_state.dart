import 'package:crg_flutter_app/model/leased_property/leased_property_model.dart';

class LeasedManageState {
  final List<LeasedPropertyModel>? leasedPropertyModel;

  LeasedManageState({this.leasedPropertyModel,});

  LeasedManageState copyWith({List<LeasedPropertyModel>? leasedPropertyModel,}) {
    return LeasedManageState(leasedPropertyModel: leasedPropertyModel ?? this.leasedPropertyModel,);
  }
}
