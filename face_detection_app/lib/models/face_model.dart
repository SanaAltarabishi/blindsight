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
      name: json['name'],
      filename: json['filename'],
      imageBase64: json['image'],
      size: json['size'],
      created: (json['created'] as num).toDouble(),
    );
  }

  DateTime get createdDate => DateTime.fromMillisecondsSinceEpoch(
        (created * 1000).toInt(),
      );

  String get sizeFormatted {
    if (size < 1024) return '$size B';
    if (size < 1024 * 1024) return '${(size / 1024).toStringAsFixed(1)} kB';
    return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}