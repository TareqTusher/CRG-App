import 'dart:io';

import 'package:crg_flutter_app/features/property_manage/providers/upload_image/upload_image_state.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';

class UploadImageNotifier extends StateNotifier<UploadImageState> {
  UploadImageNotifier() : super(UploadImageState(selectedImages: []));

  final ImagePicker _picker = ImagePicker();
  final int maxImageSet = 5;

  Future<void> pickImages() async {
    final List<XFile>? images = await _picker.pickMultiImage();

    if (images == null) return;

    final newImages = images.map((e) => File(e.path)).toList();

    final totalImages = state.selectedImages!.length + newImages.length;

    if (totalImages > maxImageSet) {
      final allowed = maxImageSet - state.selectedImages!.length;

      if (allowed > 0) {
        state = state.copyWith(selectedImages: state.selectedImages! + newImages.take(allowed).toList());
      }

      return;
    }

    state = state.copyWith(selectedImages: state.selectedImages! + newImages);
  }

  void removeImage(int index) {
    final updatedImages = List<File>.from(state.selectedImages!);
    updatedImages.removeAt(index);
    state = state.copyWith(selectedImages: updatedImages);
  }
}

final uploadImageProvider = StateNotifierProvider<UploadImageNotifier, UploadImageState>((ref) => UploadImageNotifier());
