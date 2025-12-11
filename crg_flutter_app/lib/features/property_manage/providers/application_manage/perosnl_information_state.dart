import 'package:crg_flutter_app/model/application_manage/perosonal_information_model.dart';

class PersonalInformationState {
  final PersonalInformationModel? personalInformationModel;

  PersonalInformationState({this.personalInformationModel});

  PersonalInformationState copyWith({PersonalInformationModel? personalInformationModel,}) {
    return PersonalInformationState(personalInformationModel: personalInformationModel ?? this.personalInformationModel);
  }
}
