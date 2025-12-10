import 'package:crg_flutter_app/features/property_manage/mock_data/property_details_mock_data.dart';
import 'package:crg_flutter_app/features/property_manage/providers/property_details/property_details_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class PropertyDetailsNotifier extends StateNotifier<PropertyDetailsState> {
  PropertyDetailsNotifier() : super(PropertyDetailsState()) {
    fetchPropertyDetails();
  }

  Future<void> setIndex(index) async {
    state = state.copyWith(currentIndex: index);
  }

  Future<void> fetchPropertyDetails() async {
    final data = await DataClass().fetchMockUser();
    state = state.copyWith(propertyDetails: data);
  }
}

final propertyDetailsProvider = StateNotifierProvider<PropertyDetailsNotifier, PropertyDetailsState>((ref) {
  return PropertyDetailsNotifier();
});
