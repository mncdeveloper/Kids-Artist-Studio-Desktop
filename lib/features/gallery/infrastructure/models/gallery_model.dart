import 'package:hive/hive.dart';

import '../../../../core/constants/hive_type_ids.dart';
import '../../domain/entities/gallery_item.dart';

/// Hive-persisted representation of [GalleryItem] (Feature-04).
///
/// typeId 120 is the first reserved Gallery id.
@HiveType(typeId: HiveTypeIds.galleryRangeStart)
class GalleryItemModel {
  const GalleryItemModel({
    required this.artworkId,
    required this.title,
    required this.thumbnailPath,
    required this.updatedAt,
    this.isDraft = false,
  });

  factory GalleryItemModel.fromEntity(GalleryItem item) => GalleryItemModel(
        artworkId: item.artworkId,
        title: item.title,
        thumbnailPath: item.thumbnailPath,
        updatedAt: item.updatedAt.millisecondsSinceEpoch,
        isDraft: item.isDraft,
      );

  @HiveField(0)
  final String artworkId;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String thumbnailPath;

  @HiveField(3)
  final int updatedAt;

  @HiveField(4)
  final bool isDraft;

  GalleryItem toEntity() => GalleryItem(
        artworkId: artworkId,
        title: title,
        thumbnailPath: thumbnailPath,
        updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAt),
        isDraft: isDraft,
      );
}

/// Hand-written adapter for Gallery feature model.
class GalleryItemModelAdapter extends TypeAdapter<GalleryItemModel> {
  @override
  final int typeId = HiveTypeIds.galleryRangeStart;

  @override
  GalleryItemModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GalleryItemModel(
      artworkId: fields[0] as String,
      title: fields[1] as String,
      thumbnailPath: fields[2] as String,
      updatedAt: fields[3] as int,
      isDraft: (fields[4] as bool?) ?? false,
    );
  }

  @override
  void write(BinaryWriter writer, GalleryItemModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)..write(obj.artworkId)
      ..writeByte(1)..write(obj.title)
      ..writeByte(2)..write(obj.thumbnailPath)
      ..writeByte(3)..write(obj.updatedAt)
      ..writeByte(4)..write(obj.isDraft);
  }
}
