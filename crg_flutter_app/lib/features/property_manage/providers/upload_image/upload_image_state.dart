import 'dart:io';

class UploadImageState {
  final List<File> selectedImages;

  UploadImageState({required this .selectedImages});

  UploadImageState copyWith({List<File>? selectedImages}) {
    return UploadImageState(
      selectedImages: selectedImages ?? this.selectedImages,
    );
  }
}