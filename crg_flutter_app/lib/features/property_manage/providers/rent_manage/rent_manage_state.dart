import 'package:crg_flutter_app/model/rent_manage/details_model.dart';
import 'package:crg_flutter_app/model/rent_manage/rent_details_model.dart';
import 'package:crg_flutter_app/model/rent_manage/rent_list_model.dart';

class RentManageState {
  final List<RentListModel>? rentListModel;
  final RentDetailsModel? rentDetailsModel;
  final DetailsModel? detailsModel;

  RentManageState({this.rentListModel,this.rentDetailsModel,this.detailsModel});

  RentManageState copyWith({List<RentListModel>? rentListModel,RentDetailsModel? rentDetailsModel,DetailsModel? detailsModel}) {
    return RentManageState(rentListModel: rentListModel ?? this.rentListModel,rentDetailsModel: rentDetailsModel??this.rentDetailsModel,
    detailsModel: detailsModel??this.detailsModel);
  }
}
