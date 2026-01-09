import 'dart:io';
import 'package:face_detection_app/features/face_manager/data/models/face_model.dart' show FaceModel;
import 'package:face_detection_app/features/face_manager/data/datasources/face_api_service.dart';
import 'package:face_detection_app/features/face_manager/data/datasources/face_detections_ervice.dart';
import 'package:face_detection_app/features/face_manager/data/datasources/image_processor.dart';

abstract class FaceRemoteDataSource {
  Future<List<FaceModel>> getFaces();
  Future<String> uploadFace(String name, File originalImageFile);
  Future<String> deleteFace(String name);
}

class FaceRemoteDataSourceImpl implements FaceRemoteDataSource {
@override
Future<List<FaceModel>> getFaces() async {
  final faces = await FaceApiService.getFaces();
  return faces
      .map((f) => FaceModel(
            name: f.name,
            filename: f.filename,
            imageBase64: f.imageBase64,
            size: f.size,
            created: f.created,
          ))
      .toList();
}
  @override
  Future<String> uploadFace(String name, File originalImageFile) async {
    final processedFile = await ImageProcessor.resizeImage(originalImageFile);

    await FaceDetectionService.hasSingleFace(processedFile).timeout(
      const Duration(seconds: 15),
    );

    final message = await FaceApiService.uploadFace(name, processedFile);
    return message;
  }

  @override
  Future<String> deleteFace(String name) {
    return FaceApiService.deleteFace(name);
  }
}