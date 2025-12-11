import 'package:crg_flutter_app/features/application_manage/widgets/application_details_mock_data.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/application_details.state.dart';
import 'package:flutter_riverpod/legacy.dart';

class ApplicationDetailsNotifier extends StateNotifier<ApplicationDetailsState> {
  ApplicationDetailsNotifier() : super(ApplicationDetailsState()) {
    fetchPropertyDetails();
  }

  Future<void> fetchPropertyDetails() async {
    final data = await ApplicationDetailsData().fetchMockUser();
    state = state.copyWith(applicationDetailsModel: data);
  }
}

final applicationDetailsProvider = StateNotifierProvider<ApplicationDetailsNotifier, ApplicationDetailsState>((ref) {
  return ApplicationDetailsNotifier();
});
