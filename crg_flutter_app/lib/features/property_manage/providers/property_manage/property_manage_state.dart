import 'package:crg_flutter_app/model/property_manage_model.dart';

class PropertyState {
  final List<PropertyManageModel> properties;

  PropertyState({
    required this.properties,
  });

  PropertyState copyWith({
    List<PropertyManageModel>? properties,
  }) {
    return PropertyState(
      properties: properties ?? this.properties,
    );
  }
}