import 'package:face_detection_app/features/face_manager/domain/repositories/face_repository.dart';

class DeleteFace {
  final FaceRepository repository;

  DeleteFace(this.repository);

  Future<String> call(String name) {
    return repository.deleteFace(name);
  }
}