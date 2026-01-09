import 'dart:io';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';
import 'package:face_detection_app/features/face_manager/domain/entities/face_entity.dart';
import 'package:face_detection_app/features/face_manager/domain/usecases/get_faces.dart';
import 'package:face_detection_app/features/face_manager/domain/usecases/add_face.dart';
import 'package:face_detection_app/features/face_manager/domain/usecases/delete_face.dart';

class FaceManagerState {
  final List<FaceEntity> faces;
  final bool isLoading;
  final bool isProcessingImage;
  final String processingStep;
  final String? errorMessage;

  FaceManagerState({
    required this.faces,
    required this.isLoading,
    required this.isProcessingImage,
    required this.processingStep,
    required this.errorMessage,
  });

  factory FaceManagerState.initial() => FaceManagerState(
    faces: const [],
    isLoading: true,
    isProcessingImage: false,
    processingStep: '',
    errorMessage: null,
  );

  FaceManagerState copyWith({
    List<FaceEntity>? faces,
    bool? isLoading,
    bool? isProcessingImage,
    String? processingStep,
    String? errorMessage,
  }) {
    return FaceManagerState(
      faces: faces ?? this.faces,
      isLoading: isLoading ?? this.isLoading,
      isProcessingImage: isProcessingImage ?? this.isProcessingImage,
      processingStep: processingStep ?? this.processingStep,
      errorMessage: errorMessage,
    );
  }
}

class FaceManagerNotifier extends StateNotifier<FaceManagerState> {
  final GetFaces _getFaces;
  final AddFace _addFace;
  final DeleteFace _deleteFace;

  FaceManagerNotifier({
    required GetFaces getFaces,
    required AddFace addFace,
    required DeleteFace deleteFace,
    ImagePicker? picker,
  }) : _getFaces = getFaces,
       _addFace = addFace,
       _deleteFace = deleteFace,
       super(FaceManagerState.initial()) {
    loadFaces();
  }

  Future<void> loadFaces() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final faces = await _getFaces();
      state = state.copyWith(faces: faces, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _friendlyError(e.toString()),
      );
    }
  }

  Future<void> addFaceFlow(String name, File file) async {
    state = state.copyWith(
      isProcessingImage: true,
      processingStep: 'جاري تحضير الصورة...',
      errorMessage: null,
    );

    await Future.delayed(const Duration(milliseconds: 150));

    try {
      state = state.copyWith(
        processingStep: 'Image quality is being improved...',
      );
      // await Future.delayed(const Duration(milliseconds: 100));

      state = state.copyWith(processingStep: 'Searching for face...');
      // await Future.delayed(const Duration(milliseconds: 100));

      state = state.copyWith(processingStep: 'Uploading to Raspberry Pi...');
      //   await Future.delayed(const Duration(milliseconds: 100));

      // final message =
      await _addFace(name.trim(), file);

      state = state.copyWith(isProcessingImage: false, processingStep: '');

      await loadFaces();
      // you can ignore `message` or return it if you prefer
    } catch (e) {
      state = state.copyWith(
        isProcessingImage: false,
        processingStep: '',
        // errorMessage: _friendlyError(e.toString()),
      );
      rethrow;
    }
  }

  Future<String> deleteFace(FaceEntity face) async {
    final msg = await _deleteFace(face.name);
    await loadFaces();
    return msg;
  }

  String _friendlyError(String error) {
    if (error.contains('SocketException') || error.contains('Failed host')) {
      return 'Cannot connect to Raspberry Pi\nPlease check:\n• Both devices are on the same network\n• IP address is correct in settings';
    } else if (error.contains('لا يوجد وجه') || error.contains('no face')) {
      return 'No clear face detected in the image\nPlease select a photo with exactly one face';
    } else if (error.contains('أكثر من وجه') ||
        error.contains('multiple faces')) {
      return 'Multiple faces detected in the image\nPlease select a photo with exactly one face';
    } else if (error.contains('TimeoutException')) {
      return 'Processing timed out\nTry using a smaller or clearer image';
    }
    return 'An error occurred: ${error.length > 100 ? error.substring(0, 100) : error}';
  }
}
