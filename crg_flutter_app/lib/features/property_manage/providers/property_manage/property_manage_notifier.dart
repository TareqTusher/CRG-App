import 'package:crg_flutter_app/features/property_manage/providers/property_manage/property_manage_state.dart';
import 'package:crg_flutter_app/features/property_manage/mock_data/property_manage_mock_data.dart';
import 'package:flutter_riverpod/legacy.dart';

class PropertyNotifier extends StateNotifier<PropertyState> {
  PropertyNotifier() : super(PropertyState()) {
    fetchProperties();
  }

  Future<void> setIndex(index) async {
    state = state.copyWith(currentIndex: index);
  }

  Future<void> fetchProperties() async {
    final data = await MockData().fetchMockUser();
    state = state.copyWith(properties: data);
  }
}

final propertyManageProvider = StateNotifierProvider<PropertyNotifier, PropertyState>((ref) {
  return PropertyNotifier();
});
