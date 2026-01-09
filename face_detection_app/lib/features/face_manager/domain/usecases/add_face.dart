import 'dart:io';
import 'package:face_detection_app/features/face_manager/domain/repositories/face_repository.dart';

class AddFace {
  final FaceRepository repository;

  AddFace(this.repository);

  Future<String> call(String name, File imageFile) {
    return repository.addFace(name, imageFile);
  }
}