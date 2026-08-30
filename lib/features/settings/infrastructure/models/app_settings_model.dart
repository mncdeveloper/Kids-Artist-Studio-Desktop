import 'package:hive/hive.dart';

import '../../../../app/localization/app_language.dart';
import '../../../../app/theme/theme_manager.dart';
import '../../../../core/constants/hive_type_ids.dart';
import '../../domain/entities/app_settings.dart';

/// Hive-persisted representation of [AppSettings] (Feature-01).
///
/// The domain [AppSettings] entity carries no storage concerns; this model
/// is the serializable twin that `HiveSettingsDatasource` stores under the
/// singleton `primary` key in the `app_settings` box.
///
/// Enums are persisted by name/code (stable strings) rather than by a raw
/// index, so reordering enum values never corrupts stored rows. typeId 160
/// is the first reserved Settings id (`HiveTypeIds.settingsRangeStart`).
///
/// The adapter is declared in this file (per the ETS-06 pattern-reference
/// precedent of a hand-written adapter) and registered by
/// `HiveInitializer.registerAdapters()` — the single adapter composition
/// point.
@HiveType(typeId: HiveTypeIds.settingsRangeStart)
class AppSettingsModel {
  const AppSettingsModel({
    required this.themeMode,
    required this.language,
    required this.onboardingCompleted,
    required this.soundEnabled,
    required this.hapticsEnabled,
    this.lastReviewPromptDate,
    this.lastNotNowDate,
    this.meaningfulInteractionCount = 0,
    this.totalUsageTimeSeconds = 0,
  });

  /// Builds the persisted model from a domain entity.
  factory AppSettingsModel.fromEntity(AppSettings settings) =>
      AppSettingsModel(
        themeMode: settings.themeMode.name,
        language: settings.language.code,
        onboardingCompleted: settings.onboardingCompleted,
        soundEnabled: settings.soundEnabled,
        hapticsEnabled: settings.hapticsEnabled,
        lastReviewPromptDate: settings.lastReviewPromptDate,
        lastNotNowDate: settings.lastNotNowDate,
        meaningfulInteractionCount: settings.meaningfulInteractionCount,
        totalUsageTimeSeconds: settings.totalUsageTimeSeconds,
      );

  @HiveField(0)
  final String themeMode;

  @HiveField(1)
  final String language;

  @HiveField(2)
  final bool onboardingCompleted;

  @HiveField(3)
  final bool soundEnabled;

  @HiveField(4)
  final bool hapticsEnabled;

  @HiveField(5)
  final DateTime? lastReviewPromptDate;

  @HiveField(6)
  final DateTime? lastNotNowDate;

  @HiveField(7)
  final int meaningfulInteractionCount;

  @HiveField(8)
  final int totalUsageTimeSeconds;

  /// Restores the domain entity from this model, falling back to the
  /// canonical defaults for any value that is unknown (e.g. a newer
  /// enum value written by a future version).
  AppSettings toEntity() => AppSettings(
        themeMode: AppThemeMode.values.asNameMap()[themeMode] ??
            AppThemeMode.light,
        language: AppLanguage.fromCode(language) ?? AppLanguage.defaultLanguage,
        onboardingCompleted: onboardingCompleted,
        soundEnabled: soundEnabled,
        hapticsEnabled: hapticsEnabled,
        lastReviewPromptDate: lastReviewPromptDate,
        lastNotNowDate: lastNotNowDate,
        meaningfulInteractionCount: meaningfulInteractionCount,
        totalUsageTimeSeconds: totalUsageTimeSeconds,
      );
}

/// Hive [TypeAdapter] for [AppSettingsModel] (typeId 160, Settings range).
class AppSettingsModelAdapter extends TypeAdapter<AppSettingsModel> {
  AppSettingsModelAdapter();

  @override
  final int typeId = HiveTypeIds.settingsRangeStart;

  @override
  AppSettingsModel read(BinaryReader reader) {
    try {
      final numOfFields = reader.readByte();
      final fields = <int, dynamic>{
        for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
      };
      
      return AppSettingsModel(
        themeMode: (fields[0] as String?) ?? AppThemeMode.light.name,
        language: (fields[1] as String?) ?? AppLanguage.defaultLanguage.code,
        onboardingCompleted: (fields[2] as bool?) ?? false,
        soundEnabled: (fields[3] as bool?) ?? true,
        hapticsEnabled: (fields[4] as bool?) ?? true,
        lastReviewPromptDate: fields[5] as DateTime?,
        lastNotNowDate: fields[6] as DateTime?,
        meaningfulInteractionCount: (fields[7] as int?) ?? 0,
        totalUsageTimeSeconds: (fields[8] as int?) ?? 0,
      );
    } catch (e) {
      // Recovery: If the format is invalid (e.g. from an older manual adapter),
      // return defaults. The next 'write' will fix the format.
      final def = AppSettings.defaults();
      return AppSettingsModel.fromEntity(def);
    }
  }

  @override
  void write(BinaryWriter writer, AppSettingsModel obj) {
    writer
      ..writeByte(9) // version/field count
      ..writeByte(0)..write(obj.themeMode)
      ..writeByte(1)..write(obj.language)
      ..writeByte(2)..write(obj.onboardingCompleted)
      ..writeByte(3)..write(obj.soundEnabled)
      ..writeByte(4)..write(obj.hapticsEnabled)
      ..writeByte(5)..write(obj.lastReviewPromptDate)
      ..writeByte(6)..write(obj.lastNotNowDate)
      ..writeByte(7)..write(obj.meaningfulInteractionCount)
      ..writeByte(8)..write(obj.totalUsageTimeSeconds);
  }
}
