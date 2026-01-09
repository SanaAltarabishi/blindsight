import 'dart:io';
import 'package:face_detection_app/features/face_manager/data/datasources/face_remote_datasource.dart';
import 'package:face_detection_app/features/face_manager/domain/entities/face_entity.dart';
import 'package:face_detection_app/features/face_manager/domain/repositories/face_repository.dart';

class FaceRepositoryImpl implements FaceRepository {
  final FaceRemoteDataSource remoteDataSource;

  FaceRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<FaceEntity>> getFaces() async {
    final models = await remoteDataSource.getFaces();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<String> addFace(String name, File imageFile) {
    return remoteDataSource.uploadFace(name, imageFile);
  }

  @override
  Future<String> deleteFace(String name) {
    return remoteDataSource.deleteFace(name);
  }
}