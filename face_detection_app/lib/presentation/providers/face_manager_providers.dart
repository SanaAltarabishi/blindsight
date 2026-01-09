import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:face_detection_app/features/face_manager/data/datasources/face_remote_datasource.dart';
import 'package:face_detection_app/features/face_manager/data/repositories/face_repository_impl.dart';
import 'package:face_detection_app/features/face_manager/domain/usecases/add_face.dart';
import 'package:face_detection_app/features/face_manager/domain/usecases/delete_face.dart';
import 'package:face_detection_app/features/face_manager/domain/usecases/get_faces.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'face_manager_notifier.dart';

final faceRemoteDataSourceProvider = Provider<FaceRemoteDataSource>((ref) {
  return FaceRemoteDataSourceImpl();
});

final faceRepositoryProvider = Provider((ref) {
  final ds = ref.watch(faceRemoteDataSourceProvider);
  return FaceRepositoryImpl(ds);
});

final getFacesProvider = Provider((ref) {
  final repo = ref.watch(faceRepositoryProvider);
  return GetFaces(repo);
});

final addFaceProvider = Provider((ref) {
  final repo = ref.watch(faceRepositoryProvider);
  return AddFace(repo);
});

final deleteFaceProvider = Provider((ref) {
  final repo = ref.watch(faceRepositoryProvider);
  return DeleteFace(repo);
});

final faceManagerNotifierProvider =
    StateNotifierProvider<FaceManagerNotifier, FaceManagerState>((ref) {
  return FaceManagerNotifier(
    getFaces: ref.watch(getFacesProvider),
    addFace: ref.watch(addFaceProvider),
    deleteFace: ref.watch(deleteFaceProvider),
  );
});