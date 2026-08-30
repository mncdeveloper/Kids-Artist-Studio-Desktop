import 'package:hive/hive.dart';
import '../../../../core/constants/hive_type_ids.dart';
import '../../domain/entities/lesson_progress.dart';

/// Hive-persisted representation of [LessonProgress] (Phase 8B-7).
@HiveType(typeId: HiveTypeIds.learnRangeStart)
class LessonProgressModel {
  const LessonProgressModel({
    required this.lessonId,
    required this.completed,
    required this.lastStepIndex,
    required this.stars,
    required this.lastActivityAt,
    this.completedAt,
    this.practiceStrokes = const {},
  });

  factory LessonProgressModel.fromEntity(LessonProgress entity) => LessonProgressModel(
        lessonId: entity.lessonId,
        completed: entity.completed,
        lastStepIndex: entity.lastStepIndex,
        stars: entity.stars,
        lastActivityAt: entity.lastActivityAt.millisecondsSinceEpoch,
        completedAt: entity.completedAt?.millisecondsSinceEpoch,
        practiceStrokes: entity.practiceStrokes,
      );

  @HiveField(0)
  final String lessonId;

  @HiveField(1)
  final bool completed;

  @HiveField(2)
  final int lastStepIndex;

  @HiveField(3)
  final int stars;

  @HiveField(4)
  final int? completedAt;

  @HiveField(5)
  final int lastActivityAt;

  @HiveField(6)
  final Map<int, List<List<double>>> practiceStrokes;

  LessonProgress toEntity() => LessonProgress(
        lessonId: lessonId,
        completed: completed,
        lastStepIndex: lastStepIndex,
        stars: stars,
        completedAt: completedAt != null ? DateTime.fromMillisecondsSinceEpoch(completedAt!) : null,
        lastActivityAt: DateTime.fromMillisecondsSinceEpoch(lastActivityAt),
        practiceStrokes: practiceStrokes,
      );
}

/// Hand-written adapter for LessonProgressModel (Phase 8B-7).
class LessonProgressModelAdapter extends TypeAdapter<LessonProgressModel> {
  @override
  final int typeId = HiveTypeIds.learnRangeStart;

  @override
  LessonProgressModel read(BinaryReader reader) => LessonProgressModel(
        lessonId: reader.readString(),
        completed: reader.readBool(),
        lastStepIndex: reader.readInt(),
        stars: reader.readInt(),
        completedAt: reader.readIntOrNull(),
        lastActivityAt: reader.readInt(),
        practiceStrokes: reader.readMap().cast<int, List<dynamic>>().map(
              (k, v) => MapEntry(k, v.map((s) => (s as List).cast<double>()).toList()),
            ),
      );

  @override
  void write(BinaryWriter writer, LessonProgressModel obj) {
    writer.writeString(obj.lessonId);
    writer.writeBool(obj.completed);
    writer.writeInt(obj.lastStepIndex);
    writer.writeInt(obj.stars);
    writer.writeIntOrNull(obj.completedAt);
    writer.writeInt(obj.lastActivityAt);
    writer.writeMap(obj.practiceStrokes);
  }
}

extension on BinaryReader {
  int? readIntOrNull() {
    final hasValue = readBool();
    return hasValue ? readInt() : null;
  }
}

extension on BinaryWriter {
  void writeIntOrNull(int? value) {
    writeBool(value != null);
    if (value != null) writeInt(value);
  }
}
