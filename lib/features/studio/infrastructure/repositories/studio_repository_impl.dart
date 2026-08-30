import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/services/app_info_service.dart';
import '../../domain/entities/studio_greeting.dart';
import '../../domain/repositories/studio_repository.dart';

/// Concrete [StudioRepository] (Feature-02).
///
/// Studio is a read-only dashboard facade: it does not own any persisted
/// data. Instead, it aggregates metadata from services (like
/// [AppInfoService]) and eventually other features (Drawing, Learn) to
/// provide a unified view.
///
/// Error contract (ETS-10): every repository method catches all
/// infrastructure exceptions and delegates to [FailureMapper.toFailure] so
/// raw exceptions never cross into the application layer.
class StudioRepositoryImpl implements StudioRepository {
  const StudioRepositoryImpl({required AppInfoService appInfoService})
      : _appInfoService = appInfoService;

  final AppInfoService _appInfoService;

  @override
  Future<StudioGreeting> getGreeting() async {
    try {
      final info = await _appInfoService.getAppInfo();

      return StudioGreeting(
        // Greeting wording is decided by the Studio feature milestone.
        message: "Let's create something amazing!",
        appName: info.appName,
      );
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }
}
