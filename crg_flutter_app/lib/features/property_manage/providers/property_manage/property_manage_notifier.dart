import 'dart:developer';

import 'package:crg_flutter_app/features/property_manage/mock_data/property_manage_mock_data.dart';
import 'package:crg_flutter_app/features/property_manage/providers/property_manage/property_manage_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class PropertyManageNotifier extends StateNotifier<PropertyManageState> {
  PropertyManageNotifier() : super(PropertyManageState()) {
    loadProperties();
    log("");
  }

  Future<void> loadProperties() async {
    log("data");
    state = state.copyWith(isLoading: true, error: null);

    try {
      final dataList = await MockData().fetchMockUser();
      state = state.copyWith(properties: dataList, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final propertyManageProvider = StateNotifierProvider<PropertyManageNotifier, PropertyManageState>((ref) => PropertyManageNotifier());
