import 'package:crg_flutter_app/features/application_manage/widgets/application_manage_mock_data.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/application_manage_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class ApplicationManageNotifier extends StateNotifier<ApplicationManageState> {
  ApplicationManageNotifier() : super(ApplicationManageState()) {
    fetchProperties();
  }

  Future<void> setIndex(index) async {
    state = state.copyWith(currentIndex: index);
  }

  Future<void> fetchProperties() async {
    final data = await ApplicationManageData().fetchMockUser();
    state = state.copyWith(applicationModel: data);
  }
}

final applicationManageProvider = StateNotifierProvider<ApplicationManageNotifier, ApplicationManageState>((ref) {
  return ApplicationManageNotifier();
});
