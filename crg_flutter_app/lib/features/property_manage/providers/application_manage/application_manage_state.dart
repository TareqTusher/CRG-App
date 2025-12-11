import 'package:crg_flutter_app/model/application_manage/application_manage_model.dart';

class ApplicationManageState {
  final List<ApplicationManageModel>? applicationModel;
  
  ApplicationManageState({this.applicationModel,});

  ApplicationManageState copyWith({List<ApplicationManageModel>? applicationModel,int? currentIndex}) {
    return ApplicationManageState(applicationModel: applicationModel ?? this.applicationModel,);
  }
}
