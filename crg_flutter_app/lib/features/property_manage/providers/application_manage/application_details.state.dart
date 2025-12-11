import 'package:crg_flutter_app/model/application_manage/application_details_model.dart';

class ApplicationDetailsState {
  final ApplicationDetailsModel? applicationDetailsModel;

  ApplicationDetailsState({this.applicationDetailsModel});

  ApplicationDetailsState copyWith({ApplicationDetailsModel? applicationDetailsModel,}) {
    return ApplicationDetailsState(applicationDetailsModel: applicationDetailsModel ?? this.applicationDetailsModel);
  }
}
