import 'package:face_detection_app/features/face_manager/domain/entities/face_entity.dart';

class FaceModel {
  final String name;
  final String filename;
  final String imageBase64;
  final int size;
  final double created;

  FaceModel({
    required this.name,
    required this.filename,
    required this.imageBase64,
    required this.size,
    required this.created,
  });

  factory FaceModel.fromJson(Map<String, dynamic> json) {
    return FaceModel(
      name: json['name'] as String,
      filename: json['filename'] as String,
      imageBase64: json['image'] as String,
      size: json['size'] as int,
      created: (json['created'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'filename': filename,
      'image': imageBase64,
      'size': size,
      'created': created,
    };
  }

  FaceEntity toEntity() => FaceEntity(
        name: name,
        filename: filename,
        imageBase64: imageBase64,
        size: size,
        created: created,
      );

  factory FaceModel.fromEntity(FaceEntity entity) => FaceModel(
        name: entity.name,
        filename: entity.filename,
        imageBase64: entity.imageBase64,
        size: entity.size,
        created: entity.created,
      );
}