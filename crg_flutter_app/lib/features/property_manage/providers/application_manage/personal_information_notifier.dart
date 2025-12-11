import 'package:crg_flutter_app/features/application_manage/widgets/personal_info_mock_data.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/perosnl_information_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class PersonalInformationNotifier extends StateNotifier<PersonalInformationState> {
  PersonalInformationNotifier() : super(PersonalInformationState()) {
    fetchProperties();
  }

  Future<void> fetchProperties() async {
    final data = await PersonalInformationData().fetchMockUser();
    state = state.copyWith(personalInformationModel: data);
  }
}

final personalInformationProvider = StateNotifierProvider<PersonalInformationNotifier, PersonalInformationState>((ref) {
  return PersonalInformationNotifier();
});
