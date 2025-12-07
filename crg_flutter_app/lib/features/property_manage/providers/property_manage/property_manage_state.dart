import 'package:crg_flutter_app/model/property_manage_model.dart';

class PropertyManageState {
  final List<PropertyManageModel> properties;
  final bool isLoading;
  final String? error;

  PropertyManageState({
    this.properties = const [],
    this.isLoading = false,
    this.error,
  });

  PropertyManageState copyWith({
    List<PropertyManageModel>? properties,
    bool? isLoading,
    String? error,
  }) {
    return PropertyManageState(
      properties: properties ?? this.properties,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}