import 'package:face_detection_app/features/face_manager/domain/entities/face_entity.dart';
import 'package:face_detection_app/features/face_manager/domain/repositories/face_repository.dart';

class GetFaces {
  final FaceRepository repository;

  GetFaces(this.repository);

  Future<List<FaceEntity>> call() {
    return repository.getFaces();
  }
}