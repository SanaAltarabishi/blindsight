import 'package:face_detection_app/features/face_manager/domain/entities/face_entity.dart';
import 'dart:io';

abstract class FaceRepository {
  Future<List<FaceEntity>> getFaces();
  Future<String> addFace(String name, File imageFile);
  Future<String> deleteFace(String name);
}