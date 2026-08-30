import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../features/drawing/presentation/pages/coloring_gallery_page.dart';
import '../../features/drawing/presentation/pages/coloring_preview_page.dart';
import '../../features/drawing/presentation/pages/coloring_workspace_page.dart';
import '../../features/learn/presentation/pages/lesson_browser_page.dart';
import '../../features/learn/presentation/pages/lesson_details_page.dart';
import '../../features/learn/presentation/pages/lesson_viewer_page.dart';
import '../../features/learn/presentation/pages/lesson_completion_page.dart';
import '../../features/studio/presentation/pages/branded_splash_page.dart';
import '../../features/studio/presentation/pages/onboarding_page.dart';
import '../../kds/dev/kds_preview_page.dart';
import '../../shared/widgets/app_not_found_view.dart';
import '../navigation/app_shell.dart';

/// Route path constants.
///
/// As of ETS-04, the five product tabs (Studio, Draw, Learn, Gallery,
/// Settings) are hosted inside [AppShell] via `IndexedStack` + bottom
/// navigation rather than being separate top-level GoRouter routes — see
/// `app/navigation/app_shell.dart`. [root] is the only top-level product
/// route. [dev] is a developer-only utility route (ETS-02) and is never
/// registered in release builds.
///
/// Note: a dedicated Splash screen (MDS-001 §2) is not implemented in
/// this architecture-only milestone — [root] resolves directly to
/// [AppShell]. Splash is deferred to a future ETS.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String root = '/home';
  static const String dev = '/dev';
  static const String coloringGallery = '/coloring';
  static const String coloringPreview = '/coloring/preview/:id';
  static const String coloringWorkspace = '/coloring/workspace/:id';
  static const String learnBrowser = '/learn/category/:categoryId';
  static const String lessonDetails = '/learn/lesson/:lessonId';
  static const String lessonViewer = '/learn/viewer/:lessonId';
  static const String lessonCompletion = '/learn/completion/:lessonId';
}

/// Builds the app-wide [GoRouter] instance.
///
/// Kept as a plain factory function (rather than a class) so it can be
/// wrapped by a Riverpod provider ([routerProvider]) without unnecessary
/// indirection.
GoRouter buildAppRouter() {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const BrandedSplashPage(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.root,
        name: 'root',
        builder: (context, state) => const AppShell(),
      ),
      GoRoute(
        path: AppRoutes.coloringGallery,
        name: 'coloring_gallery',
        builder: (context, state) => const ColoringGalleryPage(),
      ),
      GoRoute(
        path: AppRoutes.coloringPreview,
        name: 'coloring_preview',
        builder: (context, state) => ColoringPreviewPage(
          pageId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.coloringWorkspace,
        name: 'coloring_workspace',
        builder: (context, state) => ColoringWorkspacePage(
          pageId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.learnBrowser,
        name: 'learn_browser',
        builder: (context, state) => LessonBrowserPage(
          categoryId: state.pathParameters['categoryId']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.lessonDetails,
        name: 'lesson_details',
        builder: (context, state) => LessonDetailsPage(
          lessonId: state.pathParameters['lessonId']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.lessonViewer,
        name: 'lesson_viewer',
        builder: (context, state) => LessonViewerPage(
          lessonId: state.pathParameters['lessonId']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.lessonCompletion,
        name: 'lesson_completion',
        builder: (context, state) => LessonCompletionPage(
          lessonId: state.pathParameters['lessonId']!,
        ),
      ),
      // Developer-only KDS token/component preview — never available in
      // release builds (MDS-001 screen inventory does not include this
      // route).
      if (!kReleaseMode)
        GoRoute(
          path: AppRoutes.dev,
          name: 'dev',
          builder: (context, state) => const KdsPreviewPage(),
        ),
    ],
    // Unknown-route fallback (ETS-04 §4: "404 route / unknown route
    // fallback"). GoRouter routes any path that doesn't match a
    // registered route through here rather than needing an explicit
    // wildcard route registered per-path.
    errorBuilder: (context, state) => const AppNotFoundView(),
  );
}
