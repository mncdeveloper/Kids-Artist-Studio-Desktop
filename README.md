# Kids Artist Studio v2 Desktop

A Creative Learning Platform for children, built with Flutter.

**Status:** ETS-12 — Testing Infrastructure complete
(verification: see Quality Gate). Studio/Draw/Learn/Gallery/Settings are
still "Coming Soon" placeholders by design; no feature UI or business
logic exists yet.

**Google Play (Kids Artist Studio):**
[View the Android app on Google Play](https://play.google.com/store/apps/details?id=com.mncdev.kidsartiststudio)
---

## Architecture

Clean Architecture, feature-first, offline-first.

```
Presentation → Application → Domain → Infrastructure → Hive
```

Dependencies always point downward, never upward. Every feature follows
the identical four-layer pattern:

```
features/<feature>/
├── application/   (services, usecases, state)
├── domain/        (entities, repositories — interfaces only)
├── infrastructure/(datasources, models, repositories — implementations)
└── presentation/  (controllers, screens, widgets, dialogs)
```

State management is **Riverpod only** (Notifier-based). Widgets talk only
to Controllers; Controllers talk only to Repository interfaces; only
Infrastructure talks to Hive. See `lib/core/errors/failure.dart` and
`lib/core/exceptions/app_exception.dart` for the error-handling contract
between layers.

Full rationale: see MDS-002 (Technical Architecture Blueprint).

## Packages

Only the packages below are approved (PDS-001 §2–§11). No alternatives or
additions without an updated PDS.

| Purpose | Package |
|---|---|
| State management | `flutter_riverpod` |
| Routing | `go_router` |
| Local storage | `hive`, `hive_flutter` |
| Localization | `easy_localization`, `intl` |
| Animation | `flutter_animate` |
| Fonts / Icons | `google_fonts` (bundled, not runtime), `flutter_svg` |
| Utilities | `uuid`, `collection`, `equatable`, `path_provider` |
| Dev / Test | `flutter_lints`, `mocktail`, `build_runner`, `hive_generator` |

## Folder Structure

```
lib/
├── app/            # bootstrap, root widget, router, theme, localization, providers, config
├── core/           # constants, errors, exceptions, services, utils, extensions, widgets
├── kds/             # design-system token skeletons (colors, typography, spacing, radius, shadows, gradients, animations)
├── shared/          # cross-feature widgets/services/extensions/models (state building blocks added in ETS-05)
├── features/
│   ├── studio/
│   ├── drawing/
│   ├── gallery/
│   ├── learn/
│   └── settings/
└── main.dart
test/
integration_test/
assets/
```

This structure is frozen per MDS-002 §3 and PDS-001 §8.

## Aurora Design System (ETS-02 scope)

```
lib/kds/
├── design_tokens/   colors, spacing, radius, typography, elevation,
│                    durations, animation (curves), opacity, shadows,
│                    gradients, z_index
├── theme/           light_theme.dart, dark_theme.dart, aurora_theme.dart
├── dev/             kds_preview_page.dart (debug-only token preview)
└── kds.dart         barrel export — import this, not individual files
```

- All tokens are semantic (e.g. `KdsLightColors.primary`, not raw hex) —
  see each file's doc comment for the full contract.
- `light_theme.dart` / `dark_theme.dart` build `ThemeData` using **only**
  design tokens, per the ETS-02 contract.
- `AuroraTheme.light` / `AuroraTheme.dark` are the single entry point;
  `app/theme/theme_manager.dart` (ETS-01) now delegates to these instead
  of its previous `ColorScheme.fromSeed` placeholder — this fulfills the
  "future KDS milestone" its own doc comment referred to.
- A debug-only `/dev` route renders `KdsPreviewPage`, showing every
  token category for visual verification. It is compiled out of release
  builds via `kReleaseMode` and does not appear in the MDS-001 screen
  inventory.
- **Font sourcing:** typography tokens reference the bundled `Baloo2` /
  `Nunito` font families declared in `pubspec.yaml` (not the
  `google_fonts` package), per PDS-001 §6's bundled-asset requirement —
  this also satisfies ETS-02's "no widget calls GoogleFonts directly"
  rule by not using that package in the design system at all.

### Deviations from a literal reading of the ETS-02 contract — flagged for review

1. **Removed the ETS-01 empty KDS stub folders** (`kds/colors/`,
   `kds/spacing/`, `kds/radius/`, `kds/typography/`, `kds/shadows/`,
   `kds/gradients/`, `kds/animations/`), replacing them with the
   `design_tokens/` structure ETS-02 specifies. Those stubs were
   explicitly commented as placeholders for "a future KDS milestone" —
   keeping both would have created two competing, duplicate token
   systems, which violates the project's own DRY rule (PDS-001 §22/`Code
   Quality Rules`).
2. **Edited `app/theme/theme_manager.dart` (an ETS-01 file)** so it
   sources real `ThemeData` from `AuroraTheme` instead of its old
   placeholder. The contract says "Do NOT modify ETS-01 architecture" —
   the folder/layer structure is unchanged, but this one file's
   *implementation* now points at real tokens instead of a stub. Leaving
   it disconnected would mean the design system has no way to reach the
   app.
3. **Added one new route (`/dev`) to `app/router/app_router.dart`** to
   host the required preview page. Gated behind `kReleaseMode` so it
   never ships. This is not Studio/Draw/Gallery/Learn/Settings UI.

If any of these three should instead wait for an explicit follow-up
milestone, flag it and I'll revert to a stub/no-op version.

## Aurora Component Library (ETS-03 scope)

```
lib/kds/components/
├── buttons/       AuroraButton, AuroraOutlinedButton, AuroraGhostButton,
│                  AuroraIconButton, AuroraFAB
├── cards/         AuroraCard, AuroraHeroCard, AuroraGlassCard,
│                  AuroraInfoCard, AuroraFeatureCard
├── inputs/        AuroraTextField, AuroraSearchField, AuroraPasswordField
├── indicators/    AuroraLoading, AuroraLinearProgress, AuroraCircularProgress
├── dialogs/       AuroraDialog, AuroraBottomSheet
├── feedback/      AuroraSnackBar
├── navigation/    AuroraListTile, AuroraSettingsTile
├── layout/        AuroraSectionHeader
├── surfaces/      AuroraDivider, AuroraSpacer, AuroraContainer
├── empty_state/   AuroraEmptyState
├── chips/         AuroraChip, AuroraFilterChip, AuroraChoiceChip
├── badges/        AuroraBadge, NotificationBadge, StatusBadge
├── avatars/       AuroraAvatar, AuroraGradientAvatar
├── images/        AuroraNetworkImage, AuroraAssetImage
├── animations/    FadeIn, SlideUp, ScaleIn, StaggerColumn, AnimatedCard
├── previews/      /dev preview sections for every category above
└── components.dart  barrel export — import this, not individual folders
```

- Every component reads colors/typography via `Theme.of(context)` (itself
  built purely from `kds/design_tokens/`, see ETS-02) and reads
  spacing/radius/gradients/shadows/durations/curves directly from
  `design_tokens/`, since `ThemeData` has no dedicated slot for those. No
  component contains a hardcoded color, spacing, radius, or duration
  literal.
- **Folder-mapping decisions** (the spec's section headers don't map
  1:1 onto its own folder list, so these were inferred): `AuroraSnackBar`
  → `feedback/` (transient user feedback, distinct from modal
  `dialogs/`); `AuroraListTile`/`AuroraSettingsTile` → `navigation/`;
  `AuroraSectionHeader` → `layout/`; `AuroraDivider`/`AuroraSpacer`/
  `AuroraContainer` → `surfaces/` (matches the spec's own "SURFACES"
  section).
- **Preview coverage** (`/dev` route, "Components" tab): every category
  is registered. States shown are **default / disabled / loading /
  small / large** wherever a component actually supports that state
  (e.g. `AuroraDivider` has no "loading" state — it isn't shown as one),
  plus a generic `PreviewLightDark` wrapper reused across sections for
  light/dark coverage rather than duplicating theme-wrapping logic in
  each of the ~40 components individually.
- `AuroraNetworkImage` / `AuroraAssetImage` previews are descriptive
  only (no live network call or bundled asset — none are shipped yet
  per ETS-01/02 known limitations) so the `/dev` page stays usable
  offline.
- **SDK bump:** `pubspec.yaml`'s minimum SDK was raised to
  Flutter ≥3.27 / Dart ≥3.6 in this milestone — components use
  `Color.withValues(alpha:)` (the current, non-deprecated API), which
  isn't available on the older floor ETS-01 originally set.

## App Shell & Navigation (ETS-04 scope)

```
lib/app/navigation/
├── app_shell.dart            AppShell — IndexedStack + NavigationBar host
├── navigation_controller.dart Riverpod tab-index state (AppTab enum)
└── navigation.dart            barrel

lib/shared/widgets/
├── app_loading_view.dart      wraps AuroraLoading
├── app_error_view.dart        wraps AuroraEmptyState (error framing)
├── app_empty_view.dart        wraps AuroraEmptyState (generic empty)
├── app_not_found_view.dart    404 fallback (wraps AuroraScaffold)
└── shared_widgets.dart        barrel

features/{studio,drawing,learn,gallery,settings}/presentation/pages/
└── <feature>_page.dart        "Coming Soon" placeholder per tab
```

- `AppShell` hosts the five tabs via `IndexedStack` (state-preserving —
  no tab rebuilds when switching) + a Material 3 `NavigationBar`. Active
  tab comes from `navigationControllerProvider` (Riverpod), not local
  widget state.
- Each placeholder page is `AuroraScaffold` → `AuroraSectionHeader` →
  `AuroraEmptyState` ("Coming Soon") — no feature logic, no hardcoded
  colors/spacing.
- Router simplified to two top-level routes: `/` → `AppShell`, `/dev` →
  the KDS preview (unchanged, still stripped from release builds). Tab
  switching is in-shell state, not separate GoRouter routes. Unknown
  paths resolve via `GoRouter.errorBuilder` → `AppNotFoundView`.

### Decisions flagged for review

1. **Added `AuroraScaffold`** (`kds/components/surfaces/aurora_scaffold.dart`).
   ETS-04 requires every placeholder page to use it, but ETS-03 never
   defined it. Kept minimal: `SafeArea` + token-driven default padding
   around `Scaffold`.
2. **`lib/core/widgets/placeholder_page.dart` removed.** ETS-01's
   generic placeholder is fully superseded by the five real
   `<Feature>Page` widgets — keeping it would be dead code (PDS-001 code
   quality rules forbid this). `core/widgets/` is now an empty, reserved
   folder.
3. **Splash screen deferred.** MDS-001 §2 lists a Splash screen before
   the Studio Dashboard, but ETS-04's own routing spec states `/` →
   `AppShell` directly. Root now skips Splash entirely; implementing it
   is left for a future milestone.
4. **Feature routes consolidated.** The individual `/studio`, `/draw`,
   `/learn`, `/gallery`, `/settings` GoRouter routes from ETS-01/02 are
   removed — those five destinations are now tabs inside `AppShell`,
   not separate routed pages, per ETS-04's explicit route list (only
   `/` and `/dev`).
5. **`test/widget_test.dart` and `integration_test/app_test.dart`
   updated** — they previously asserted the old "Splash" placeholder
   text, which no longer exists. They now assert `AppShell` boots,
   shows the Studio tab by default, and that tapping a `NavigationBar`
   destination switches tabs.

## State Management Architecture (ETS-05 scope)

```
lib/shared/models/
├── view_state.dart      sealed ViewState<T> (idle/loading/success/failure) + guard()
└── shared_models.dart   barrel
```

- **Canonical async pattern (approved):** a feature controller is a
  Riverpod `Notifier<ViewState<T>>`. `ViewState` is a sealed union —
  `ViewIdle`, `ViewLoading`, `ViewSuccess<T>`, `ViewFailure<Failure>` —
  with exhaustive `when`/`map`/`maybeWhen`/`maybeMap`, `is*` getters, and
  `ViewState.guard`. Widgets render via `when`; no `Object` errors and no
  "is it loading?" null-checks ever reach the UI.
- **Error flow (frozen contract):** repository methods return `Future<T>`
  and **throw typed `Failure` subclasses** (approved). Controllers wrap
  every repository call in `ViewState.guard`, which maps a thrown
  `Failure` → `ViewFailure` (same instance) and any other error →
  `UnknownFailure`. The ETS-04 shared views (`AppLoadingView`,
  `AppErrorView(onRetry:)`, `AppEmptyView`) render the resulting states.
- **Provider taxonomy (new code only):** `Notifier` + `NotifierProvider`
  for sync/UI state (default); `Notifier<ViewState<T>>` +
  `NotifierProvider` for async feature state (primary); plain `Provider`
  for DI/immutable services (e.g. repository seams); `FutureProvider`
  for read-only derived async (narrow); `.family` + `.autoDispose` for
  parameterized/lifetimed state. `StateProvider` / `StateNotifierProvider`
  are **banned** in new code. All providers are declared manually — no
  `riverpod_generator` / `riverpod_lint` (not on the approved package
  list, PDS-001 §2–§11).
- **Ownership & DI seam:** controller classes + their `NotifierProvider`s
  live in `presentation/controllers/<feature>_controller.dart`; concrete
  state models in `application/state/<feature>_state.dart`. Controllers
  depend only on repository **interfaces** (domain) via a plain `Provider`
  declared in the feature's infrastructure layer. That seam has **no
  default implementation** and must be satisfied by an override (tests) or
  by real wiring (ETS-09 Dependency Injection).
- **Naming / lifetime / rebuild rules:** `<Feature>Controller` +
  `<feature>ControllerProvider`; existing app-level providers
  (`themeProvider`, `navigationControllerProvider`) stay as-is. Feature
  screen state is `.autoDispose`; app-level state is keep-alive. Prefer
  `ref.watch(...select(...))` for field-level rebuilds, `ref.read` inside
  callbacks, and `Consumer` for isolated rebuilds. No new controller base
  class (approved) — `ViewState.guard` is the shared machinery.
- **Tests:** `test/shared/models/view_state_test.dart` (16 cases) and
  `test/state_management/controller_pattern_test.dart` (6 cases) prove the
  pattern end-to-end: `ViewState` behavior + `guard` mapping, and the
  controller wiring via `ProviderContainer` with `overrideWithValue`
  (repository) and `overrideWith` (controller), including a widget-tree
  state-transition test.

### ETS-05 decisions (all approved)

1. Sealed `ViewState<T>` + `Notifier` is the single async state pattern.
2. Repositories `throw Failure` (no `Result<T>` wrapper introduced).
3. Existing app-level providers are **not** renamed to the new convention.
4. No shared controller base class — plain `Notifier` subclasses.

### Deviation flagged during verification

`pubspec.yaml` had a pre-existing, build-blocking dependency conflict:
`intl ^0.19.0` cannot resolve against the SDK's pinned `intl 0.20.2`
(via `flutter_localizations` from `easy_localization`). Bumped to
`intl ^0.20.2` — a dependency constraint only, no architecture change;
without it `flutter pub get`, `flutter analyze`, and `flutter test` all
fail at resolution.

## Storage Architecture (ETS-06 scope)

```
lib/core/
├── constants/hive_box_names.dart      HiveBoxNames — box schema constants + naming contract
├── services/hive_initializer.dart     HiveInitializer — initFlutter + adapter registration + box opening
└── errors/failure_mapper.dart         FailureMapper — AppException -> Failure at the repository boundary
```

- **Hive bootstrap (was the ETS-01 placeholder).** `bootstrap()` now
  delegates to `HiveInitializer.initialize()`, which calls
  `Hive.initFlutter()`, registers every `TypeAdapter`, and opens the
  app-level boxes — today the `app_settings` box (theme/locale
  persistence, written by the Settings feature milestone). `initialize()`
  is decomposed into public `registerAdapters()` / `openBoxes()` so unit
  tests drive them against a temp directory (`Hive.init`, no plugin).
- **Box schema contract.** All box names live in `HiveBoxNames`
  (lowercase `snake_case`; app-level names unprefixed, feature names
  prefixed `<feature>_<entity>`). Feature milestones add their box
  constants here and their adapter registrations to
  `HiveInitializer.registerAdapters()` — a single composition point,
  mirroring how the bootstrap is the app's DI root.
- **Repository wiring pattern (frozen contract, MDS-002 §9), proven in
  `test/storage/storage_pattern_test.dart`:**
  1. Datasource (`infrastructure/datasources/`) reads/writes a
     `Hive.box<T>` and throws `AppException` subtypes — `CacheException`
     on a miss, `DataSourceException` on Hive I/O failure.
  2. Repository (`infrastructure/repositories/`) catches everything and
     delegates to `FailureMapper.toFailure(...)` — the one consistent
     `AppException -> Failure` boundary; raw exceptions never cross.
  3. Controller wraps the repository in `ViewState.guard` (ETS-05) so
     `Failure` -> `ViewFailure` reaches the UI.
  The pattern test runs against a real temp-dir Hive box with a
  hand-written `TypeAdapter` (user-facing `typeId` must be 0–223).
- **Tests:** `test/core/errors/failure_mapper_test.dart`,
  `test/core/services/hive_initializer_test.dart`, and
  `test/storage/storage_pattern_test.dart`.

### Deviation flagged during verification

`lib/app/bootstrap.dart` (an ETS-01 file) had its `_initHive()` placeholder
replaced with a call to `HiveInitializer.initialize()`. Folder/layer
structure is unchanged; this is the same "a completed module must be able
to reach the app" justification ETS-02 used for `theme_manager.dart`, and
ETS-06 is the milestone that owns Hive initialization. No feature
models/adapters/boxes are registered — none exist yet.

## Localization Architecture (ETS-07 scope)

```
lib/app/localization/
├── app_language.dart             AppLanguage enum — typed, single source of truth
└── localization_config.dart      LocalizationConfig — EasyLocalization wiring (hardened)

lib/core/constants/
└── app_localization_keys.dart    AppLocalizationKeys — app-level key catalog

assets/translations/
└── en.json                       English strings (keys, no interpolation yet)
```

- **`AppLanguage` is the single source of truth** (ETS-07 §1.2). Each value
  carries its BCP-47 `code` (also the translation filename `<code>.json`),
  a native `label` for a future picker, and its Flutter `Locale`. Today the
  enum has one value — `english` (`en`) — per PDS-001 §9 (English-only for
  v2). To add a locale: add an enum value **and** a matching JSON file; no
  other code changes.
- **`LocalizationConfig` is now derived from `AppLanguage`**, not hardcoded
  `Locale` literals. Its public surface (`supportedLocales`,
  `fallbackLocale`, `translationsPath`) is unchanged from ETS-01, and it
  gains `isSupported` / `resolveLocale` helpers. The deviation flagged in
  ETS-01 — a single-locale `supportedLocales` with no fallback — is now a
  documented contract: English is the supported *and* fallback language
  until a locale milestone lands.
- **`AppLocalizationKeys` catalog.** App-level keys (title + navigation
  labels) are typed constants (`app.name`, `navigation.*`) instead of
  string literals. Feature keys are intentionally not here — they ship with
  their owning feature milestone, scoped `feature.<feature>.<key>`.
- **Wired into app chrome.** `MaterialApp.title` reads
  `AppLocalizationKeys.appName` (was a hardcoded string); `AppShell`'s five
  `NavigationDestination` labels read `navigation.*` keys (were hardcoded
  `'Studio'`/`'Draw'`/...). `context.tr(...)` is the read path.
- **Tests** (`test/localization/`, 11 cases): `app_language_test.dart`
  (4), `localization_config_test.dart` (5), and
  `localization_keys_test.dart` (2) — the last keeps the key catalog and
  `en.json` in lockstep **in both directions** (every catalog key must
  exist with a non-empty value, and every JSON string key must be
  catalogued), so adding a translation without cataloguing it (or vice
  versa) fails CI.

### ETS-07 deviations flagged during verification

1. **`lib/app/bootstrap.dart` still uses `startLocale: Locale('en')`.** It
   predates `AppLanguage`; ETS-07 §5's `getSavedLocale()` / `saveLocale()`
   are deliberately **not** implemented — they need a persistence layer
   (the `app_settings` Hive box from ETS-06) plus a language-picker UI,
   both of which are out of ETS-07 scope. When a locale milestone lands,
   the starting locale should come from
   `AppLanguage.fromLocaleOrFallback(...)` / `LocalizationConfig.resolveLocale(...)`.
2. **EasyLocalization, not `flutter_localizations`.** The ETS-07 §2.2
   example uses `GlobalMaterialLocalizations`, but the approved package
   list (PDS-001 §9) is `easy_localization` — which already supplies
   Material/Cupertino/Widgets localizations through its delegates. Swapping
   delegates would contradict the approved package list.
3. **`en.json` is bare strings (no `%`-style placeholders, no plurals).**
   Current UI text is static labels; interpolation/pluralization rules
   arrive with the features that need them, using
   `context.tr(key, namedArgs: ...)` / `context.plural(...)`.

## Service Layer Architecture (ETS-08 scope)

```
lib/core/services/
├── app_info_service.dart      AppInfoService contract + AppInfo value object
├── connectivity_service.dart  ConnectivityService contract
└── services.dart              barrel — import this, not individual files

lib/app/providers/
└── service_providers.dart     ServiceProviders — DI seams for every service contract
```

- **Service contracts live in `lib/core/services/`** as `abstract interface
  class` declarations — contract only, no implementation. Each contract
  documents its semantics, the consumers that will use it, and the fact
  that its concrete implementation ships later (ETS-09 / feature
  milestone). `lib/core/services/services.dart` is the barrel; import it,
  not individual files.
- **Provider wiring lives in `lib/app/providers/service_providers.dart`**
  as `ServiceProviders`, following the exact ETS-05 DI-seam contract: a
  plain `Provider` typed to the service **interface** with **no default
  implementation** — it `throw`s `UnimplementedError` when read
  un-overridden. A seam is satisfied only by an override
  (`overrideWithValue` in tests) or by real wiring in ETS-09 Dependency
  Injection. This is the same pattern a feature repository seam uses, now
  applied app-level.
- **Contracts shipped (both app-level, cross-cutting, no feature logic):**
  - `AppInfoService` — static app metadata (name, version, build,
    platform) via an immutable `AppInfo` value object. Consumers: future
    Settings "About", log/crash context.
  - `ConnectivityService` — offline-first awareness (`isOnline` +
    `connectivityChanges` broadcast stream; current state is NOT replayed
    on listen — read `isOnline` first). Consumers: anything that gates a
    network operation. A real implementation would need a connectivity
    package, which is **not** yet on the approved list — contract only.
- **Why `ServiceProviders` (a final class) rather than top-level
  `final` providers?** Namespacing. `routerProvider` / `themeProvider`
  predate a service layer; ETS-08 introduces many seams at once, so they
  are grouped under one discoverable `ServiceProviders` namespace
  (`ServiceProviders.appInfoService`) rather than polluting the top-level
  provider namespace. Feature repository seams keep their existing
  per-feature top-level convention.
- **Tests** (`test/services/service_layer_test.dart`, 7 cases): prove the
  seam contract end-to-end — un-overridden seams throw `UnimplementedError`
  (both services), `overrideWithValue` injects a fake at the container
  level, a derived `FutureProvider` consumer reads through the overridden
  service, the connectivity stream emits offline/online transitions, and a
  widget-tree `ProviderScope` override is readable through a `ConsumerWidget`.

### ETS-08 deviations flagged during verification

1. **Only two contracts ship.** `AppInfoService` and `ConnectivityService`
   are the only app-level services this milestone needs to prove the
   pattern — the spec's "build service contracts only" is a pattern
   milestone, not a catalog-filling exercise. Analytics ships separately
   in ETS-11 (Analytics Abstraction), and error-reporting belongs to
   ETS-10; both are intentionally absent here.
2. **`ServiceProviders` namespacing** (see above) — a deliberate deviation
   from the repo's top-level `final` provider style, chosen for
   discoverability as the seam count grows.

## Dependency Injection & Composition Root (ETS-09 scope)

```
lib/app/providers/
├── repository_providers.dart    RepositoryProviders — one seam per repository contract
└── datasource_providers.dart    DatasourceProviders — one seam per datasource contract

features/<feature>/domain/repositories/
└── <feature>_repository.dart    Contract only (abstract interface, no methods yet)

features/<feature>/infrastructure/datasources/
└── <feature>_datasource.dart    Contract only (abstract interface, no methods yet)
```

- **Frozen dependency direction** (ETS-09, enforced by convention and
  proven by the wiring-shape test below):

  ```
  UI → Controller → Repository → { Datasource, Service } → storage
  ```

  Forbidden access — none of these exist in code and must never be added:
  Controller → Datasource, Controller → Hive, UI → Repository, UI →
  Service, Repository → Hive box. Controllers depend only on repositories;
  repositories depend only on datasources and services; datasources are the
  bottom boundary and never expose Hive upward (ETS-06).
- **Repository contracts.** `StudioRepository`, `GalleryRepository`,
  `LearnRepository`, `SettingsRepository` are empty `abstract interface
  class` types in each feature's `domain/repositories/` — seams only, with
  doc comments recording their layer position and wiring rules. The method
  surface ships with ETS-10 Repository Architecture / feature milestones.
- **Datasource contracts.** `StudioDatasource`, `GalleryDatasource`,
  `LearnDatasource`, `SettingsDatasource` in each feature's
  `infrastructure/datasources/` — same seam-only shape, documented as the
  bottom boundary (AppException on failure, never raw Hive).
- **Composition root.** `RepositoryProviders` / `DatasourceProviders`
  declare one plain `Provider` per contract, each typed to its interface
  with **no default implementation** — reading a seam without an override
  throws `UnimplementedError` (the ETS-05/ETS-08 DI-seam contract). These
  two files are the single composition point: a feature milestone replaces
  a seam's throwing body with a real construction wired from the matching
  datasource/service seams. App-level services remain in
  `ServiceProviders` (ETS-08); the ETS-09 seams are namespaced the same
  way (`RepositoryProviders.studioRepository`,
  `DatasourceProviders.settingsDatasource`).
- **Provider ownership** (frozen): providers that only expose a contract
  live in the composition root (`app/providers/`); controllers/providers
  that consume a repository stay in their feature's `presentation/` layer
  and depend on the seam, never on a concrete repository.
- **Override strategy.** Tests inject fakes through
  `overrideWithValue(...)` (instance) or `overrideWith(...)` (builder that
  may `ref.read` lower seams). The canonical repository construction shape
  — a repository built from its datasource + service seams — is
  demonstrated by `_WiredSettingsRepository` in
  `test/di/provider_override_test.dart`, which is exactly the shape a real
  feature repository constructor will use.
- **Tests** — `test/di/` (11 cases):
  - `composition_root_test.dart` (4): every repository and datasource seam
    is unwired (`UnimplementedError`) and independently satisfiable via
    `overrideWithValue`.
  - `provider_override_test.dart` (7): repository override via
    `overrideWith`/`overrideWithValue`; datasource override; service
    override through ETS-08 `ServiceProviders`; full-stack container-level
    overrides (`ProviderContainer`) resolving datasource → service →
    repository; and widget-tree overrides (`ProviderScope`) reaching a
    `ConsumerWidget`.

### ETS-09 decisions / deviations

1. **Empty contract interfaces.** Repository/datasource types declare no
   methods yet — ETS-09 is wiring architecture only ("interfaces only, no
   implementations"). Method surfaces belong to ETS-10 Repository
   Architecture, which is why ETS-10 is the next stage.
2. **No `drawing` repository/datasource seam.** The Drawing Workspace's
   contracts are deliberately deferred with its engine (a future feature
   milestone); ETS-09 ships seams for the four data-bearing features.
3. **`RepositoryProviders` / `DatasourceProviders` namespacing** matches
   the ETS-08 `ServiceProviders` decision (documented in ETS-08) rather
   than the spec's top-level `final` provider example — consistency wins;
   the DI-seam semantics are identical.

## Repository Architecture (ETS-10 scope)

ETS-10 replaces the empty ETS-09 contract interfaces with the approved
method surfaces, adds the deferred Drawing seam (closing the ETS-09
gap), and freezes the storage schema. Per the approved decisions:
**Studio stays a facade (no datasource)**, **Drawing owns strokes /
Gallery owns metadata**, and **the Learn catalog is bundled assets** —
only progress is persisted.

```
lib/core/constants/
├── hive_box_names.dart    Box registry — app_settings + feature boxes (ETS-10)
├── hive_type_ids.dart     typeId reservation ranges, by feature (ETS-10)
└── storage_keys.dart      'primary' singleton + 'draft:' prefix (ETS-10)

features/<feature>/domain/
├── entities/              CanvasDrawing, GalleryItem, Lesson(+Category),
│                          LessonProgress(+Summary), AppSettings, StudioGreeting
├── errors/                ArtworkNotFoundFailure, GalleryItemNotFoundFailure,
│                          LessonNotFoundFailure (extend core Failure)
└── repositories/          Contract interfaces with approved method surfaces

features/<feature>/infrastructure/datasources/
└── <feature>_datasource.dart  Thin typed storage boundaries (AppException only)
```

- **Approved method surfaces** (the contract feature milestones implement):
  - `StudioRepository` — `getGreeting()` only. Studio has no local storage;
    it is a pure facade deriving copy from app metadata (e.g. `AppInfoService`).
  - `DrawingRepository` — `saveStrokes/loadStrokes`, `saveDraft/loadDraft/
    deleteDraft`, `deleteStrokes` over `CanvasDrawing`. `load*` throw
    `ArtworkNotFoundFailure`; owns the stroke payload (`drawing_strokes`,
    `drawing_drafts` boxes).
  - `GalleryRepository` — `getItems({offset,limit})`, `getItemById`,
    `addItem/updateItem/removeItem`, `getRecent({limit})` over `GalleryItem`
    metadata (sorted by `updatedAt` descending). `getItemById`/`updateItem`/
    `removeItem` throw `GalleryItemNotFoundFailure`.
  - `LearnRepository` — `getLessons({category})`, `getLessonById`,
    `getFeaturedLessons({limit})`, `getProgress`, `setProgress`,
    `getProgressSummary`. Catalog is read-only bundled assets; only
    `LessonProgress` is persisted. `getLessonById` throws `LessonNotFoundFailure`.
  - `SettingsRepository` — `getSettings` (returns `AppSettings.defaults()`
    when nothing stored), `setThemeMode`, `setLocale`, `setOnboardingCompleted`,
    `setSoundEnabled`, `setHapticsEnabled`, `resetSettings`. Settings is the
    **sole writer** of the `app_settings` box.
- **Datasource boundaries** — `DrawingDatasource` (`getStrokes/putStrokes/
  deleteStrokes`, `getDraft/putDraft/deleteDraft`), `GalleryDatasource`
  (`getItems/getItemById/putItem/removeItem`), `LearnDatasource`
  (`getLessonCatalog/getProgressRows/putProgress`), `SettingsDatasource`
  (`getSettings/putSettings`). All are thin typed wrappers over their box and
  throw `AppException` subtypes on failure (ETS-06) — never raw Hive.
- **Box schema** (frozen, `HiveBoxNames`): `app_settings` (single row),
  `drawing_strokes` / `drawing_drafts` (keyed by `artworkId`, drafts use the
  `draft:` key prefix), `gallery_artworks` (one `GalleryItem` per row),
  `learn_progress` (one `LessonProgress` per `lessonId`). Feature boxes are
  opened by their owning feature's datasource (or eagerly at boot if a
  feature chooses).
- **typeId reservations** (frozen, `HiveTypeIds`): Drawing 100–119, Gallery
  120–139, Learn 140–159, Settings 160–179 — within Hive's 0–223 user range.
  Concrete adapters are generated with the feature milestones.
- **Composition root amendments** — `RepositoryProviders` gains
  `drawingRepository`; `DatasourceProviders` gains `drawingDatasource` and
  drops `studioDatasource` (Studio has no storage). All seams keep the
  `UnimplementedError` contract until a feature milestone wires them.
- **Tests** — `test/di/repository_architecture_test.dart` (11 cases):
  repository seams overridable per feature; a wired repository reading its
  lower-layer datasource seam; studio facade greeting; settings defaults;
  feature ownership boundaries (drawing payload vs gallery metadata; catalog
  value vs progress data); storage conventions (box names, unique typeId
  ranges within 0–223, singleton/draft keys); feature failures extending core
  `Failure`; and ETS-08 service seams remaining intact. The existing
  `composition_root_test.dart` (now 5) and `provider_override_test.dart` (7)
  fakes implement the approved surfaces.

### ETS-10 decisions / deviations

1. **Studio facade confirmed.** Per the approved plan, `StudioRepository`
   stays (minimal facade, `getGreeting()`); the ETS-09 `StudioDatasource`
   contract and seam are removed — Studio owns no persisted data.
2. **Artwork split confirmed.** Drawing owns the stroke payload
   (`CanvasDrawing`), Gallery owns metadata (`GalleryItem`); the two share
   `artworkId` (UUID v4) and are dual-written at the application layer. No
   feature crosses the ownership boundary.
3. **Bundled lessons confirmed.** The lesson catalog is read-only bundled
   assets; only `learn_progress` rows are stored.
4. **Storage schema centralized** in `core/constants/` — box names, typeId
   ranges, and key prefixes are the single registry; code and tests never
   inline storage identifiers.

## Analytics Abstraction (ETS-11 scope)

```
lib/core/services/
└── analytics_service.dart    AnalyticsService contract + AnalyticsEvent value object

lib/app/providers/
└── service_providers.dart    ServiceProviders.analyticsService — the ETS-08-style seam
```

- **Contract only, no implementation.** `AnalyticsService` is an
  `abstract interface class` (the ETS-08 service pattern): it declares
  *what* the app needs — `Future<void> trackEvent(AnalyticsEvent event)` —
  not *how* events are delivered. A real provider (e.g. Firebase Analytics,
  Mixpanel, or a custom offline logger) ships later via a feature milestone;
  none is added here and no analytics package enters the approved list.
- **`AnalyticsEvent` value object** mirrors the `AppInfo` shape (ETS-08):
  immutable `name` + optional `properties` map (strings/numbers/booleans,
  never PII). Feature milestones construct events at the call site and hand
  them to the seam — they never touch a provider SDK.
- **Same DI-seam contract as ETS-08.** The seam lives in
  `ServiceProviders.analyticsService` — a plain `Provider` typed to the
  interface with **no default implementation**, throwing `UnimplementedError`
  when read un-overridden, satisfied only by `overrideWithValue`/`overrideWith`
  in tests or real wiring in a feature milestone. Consumers depend on the
  interface only, never a concrete class.
- **Semantics recorded in the contract:** recording is fire-and-forget from
  the consumer's perspective (a failing provider must never crash the calling
  feature), and the contract carries no session/user identity — identification
  is an implementation concern, not an app-level one.
- **Tests** (`test/services/analytics_service_test.dart`, 6 cases): prove the
  seam contract end-to-end — un-overridden seam throws `UnimplementedError`;
  `overrideWithValue` injects a fake (single + multiple events recorded);
  `overrideWith` replaces the builder; a widget-tree `ProviderScope` override
  is readable through a `ConsumerWidget`; and `AnalyticsEvent` value semantics
  (equals/hashCode).

## Testing Infrastructure (ETS-12 scope)

```
test/support/
├── support.dart            barrel — import this, not individual files
├── service_fakes.dart      FakeAppInfoService, FakeConnectivityService, FakeAnalyticsService
├── test_container.dart     createTestContainer({overrides}) — all service seams pre-wired
└── hive_test_harness.dart  setUpTempHive()/tearDownTempHive()/useTempHive()
```

- **Purpose.** ETS-12 is the last architecture stage before feature
  implementation. It ships the reusable test infrastructure feature
  milestones build on, so feature tests never re-declare fakes or re-implement
  the Hive temp-dir setup that the ETS-05/06/07/08/11 tests hand-rolled.
- **Shared service fakes** (`service_fakes.dart`): one fake per app-level
  service contract — `FakeAppInfoService` (returns the canonical `fakeAppInfo`),
  `FakeConnectivityService` (controllable `setOnline` + `connectivityChanges`
  stream), `FakeAnalyticsService` (records events for assertions). These are
  the exact shapes used across `test/services/` today, now centralized.
- **Test container** (`test_container.dart`): `createTestContainer({overrides})`
  builds a `ProviderContainer` with every `ServiceProviders` seam
  (`appInfoService`, `connectivityService`, `analyticsService`) already
  overridden with its fake; caller overrides win (listed last). The container
  is disposed via `addTearDown`, so tests don't manage it. Feature controller
  tests start from this instead of a bare `ProviderContainer`.
- **Hive harness** (`hive_test_harness.dart`): Hive is a singleton bound to a
  single on-disk location, so storage tests need an isolated temp dir —
  `useTempHive()` registers the `setUpAll`/`tearDownAll` pair, or call
  `setUpTempHive()`/`tearDownTempHive()` directly. Mirrors the ETS-06
  pattern-test setup exactly, without repeating it.
- **Tests** (`test/support/support_test.dart`, 7 cases): prove the
  infrastructure end-to-end — every fake behaves as documented; the test
  container wires all three service seams and honors caller overrides; the
  Hive harness opens/closes a real box and cleans the test data from disk.
- **No UI, no feature logic, no new packages** — test infrastructure only,
  consistent with every architecture milestone. Feature milestones replace
  their hand-written test setup with `test/support/` imports.

## Current Foundation (ETS-01 scope)

- App bootstrap: Flutter bindings, global error handling, EasyLocalization,
  Hive initialization (no adapters/boxes yet)
- `MaterialApp.router` wired to a Riverpod-backed theme (`themeProvider`)
  and router (`routerProvider`)
- `GoRouter` skeleton with six placeholder routes: Splash, Studio, Draw,
  Learn, Gallery, Settings
- Light/Dark/System `ThemeData` skeletons (Material 3 defaults — no Aurora
  Studio visual tokens applied yet)
- KDS token files created as empty skeletons only (no values)
- Structured logging via `LoggerService` (silent in release builds)
- Strict `analysis_options.yaml` (flutter_lints + explicit rule set)
- `test/widget_test.dart` and `integration_test/app_test.dart` verifying
  the app boots and reaches the Splash placeholder

**Explicitly out of scope for this milestone:** feature screens, business
logic, drawing functionality, KDS token values, Hive models/boxes.

## Build Instructions

This repository was generated as Dart source files only (no Flutter SDK
was available in the generating environment — see **Known Limitations**
below). Before building:

```bash
# 1. From the project root, generate the platform folders (android/, ios/, etc.)
flutter create .

# 2. Fetch dependencies
flutter pub get

# 3. Add real font binaries (see Known Limitations) to:
#    assets/fonts/baloo2/  and  assets/fonts/nunito/

# 4. Quality gate
flutter analyze
flutter test
flutter build apk --debug
```

## Known Limitations

- **Flutter SDK availability.** ETS-01–04 files were authored without an
  SDK available (static source only). ETS-05/06/07/08/09 verification ran
  on Flutter 3.44.9 / Dart 3.12.2: `flutter pub get`, `flutter analyze`
  (0 errors), and the ETS-05+06+07+08+09 test suites (62/62) all pass. A
  full `flutter build apk --debug` is still blocked by the missing fonts
  and platform folders below.
- **No platform folders.** `android/`, `ios/`, `web/`, etc. do not exist
  yet. Run `flutter create .` in the project root first (safe to run
  against an existing `lib/` — it only adds the missing platform
  scaffolding).
- **No real font binaries.** `pubspec.yaml` references Baloo 2 and Nunito
  `.ttf` files under `assets/fonts/`, but the actual font files are not
  included — only placeholder folders. The app will not build until these
  are added (or the font block is temporarily commented out).
- **KDS tokens are empty skeletons.** Files exist per the frozen
  structure, but contain no color/spacing/typography values yet, per the
  ETS-01 scope restriction.
- **No feature Hive adapters/boxes.** Hive is initialized via
  `HiveInitializer` (ETS-06): the app-level `app_settings` box is opened,
  but no feature models/adapters/boxes exist yet — those ship with their
  feature milestones.
- **Service contracts have no implementations.** ETS-08 ships the
  `AppInfoService` / `ConnectivityService` abstractions and their
  `ServiceProviders` seams; ETS-11 adds the `AnalyticsService` contract and
  seam the same way. Reading any un-overridden seam throws
  `UnimplementedError` by design. Real implementations are wired in ETS-09
  Dependency Injection / feature milestones; `ConnectivityService` also
  awaits a connectivity package being added to the approved list.
- **Repository/datasource contracts have no implementations.** ETS-09
  shipped the contract interfaces and seams; ETS-10 populated their method
  surfaces and the storage schema, but the concrete repositories/
  datasources still throw `UnimplementedError` from their seams until a
  feature milestone replaces each body with a real construction wired from
  lower seams.
- **No feature tests yet.** ETS-12 ships the shared test infrastructure
  (`test/support/`) and proves it; feature-specific unit/widget tests begin
  with the feature milestones that follow.

## Quality Gate — Status: **ETS-12 Verified (SDK available)**

| Check | Result |
|---|---|
| `flutter pub get` | Pass — after the `intl` constraint fix (see ETS-05 section) |
| `flutter analyze` | Pass — **0 errors**; 74 infos/warnings remain, all pre-existing in ETS-01–04 files |
| `flutter test` (ETS-05 suite) | Pass — **22/22** tests |
| `flutter test` (ETS-06 suites) | Pass — **11/11** tests (failure mapper, initializer, storage pattern) |
| `flutter test` (ETS-07 suites) | Pass — **11/11** tests (app_language, localization_config, localization_keys) |
| `flutter test` (ETS-08 suite) | Pass — **7/7** tests (service layer provider overrides) |
| `flutter test` (ETS-09 suites) | Pass — **11/11** tests (composition root + provider overrides) |
| `flutter test` (ETS-10 suites) | Pass — **23/23** tests (composition root 5 + provider overrides 7 + repository architecture 11) |
| `flutter test` (ETS-11 suite) | Pass — **6/6** tests (analytics service provider overrides + value object) |
| `flutter test` (ETS-12 suite) | Pass — **7/7** tests (shared fakes, test container, Hive harness) |
| `flutter test` (full suite) | 87/87 pass, 1 pre-existing failure — `test/widget_test.dart` setup throws `MissingPluginException` (`SharedPreferences` via `easy_localization`); an ETS-04 test, out of ETS-12 scope |
| `flutter build apk --debug` | Not run — blocked by pre-existing missing font binaries and no platform folders |
| Runtime exceptions | Unverified |
| App launches to AppShell / Studio tab | Unverified (implemented per spec, not device-tested) |
| Bottom navigation switches tabs, preserves state | Unverified (implemented per spec, not device-tested) |
| Localized app title + nav labels render via `context.tr` | Unverified (implemented per spec, not device-tested) |
| `/dev` KDS preview (Tokens + Components tabs) still works | Unverified (implemented per spec, not device-tested) |
| Unknown route shows 404 fallback | Unverified (implemented per spec, not device-tested) |

ETS-05/06/07/08/09/10/11/12 were verified locally with Flutter 3.44.9 /
Dart 3.12.2. `flutter test` was run with the `pubspec.yaml` fonts block
temporarily commented out (the font binaries are still missing), then
restored immediately after — the committed `pubspec.yaml` change is only
the `intl` constraint.

To reach a fully green build: add the real Baloo2/Nunito `.ttf` files
under `assets/fonts/`, run `flutter create .` for platform folders, and
mock `SharedPreferences` (or otherwise fix) in `test/widget_test.dart`.
Do not treat milestones as passing the Definition of Done until these are
confirmed locally, per the Build Instructions below.

## License & Intellectual Property

**Proprietary Software — All Rights Reserved**

Copyright © 2026 **MNCDeveloper**.

This application is independently designed, developed, and owned by MNCDeveloper.

This repository is publicly available for informational, reference, and portfolio demonstration purposes only. This project is not open-source software.

Unauthorized copying, modification, redistribution, commercial exploitation, and publication of proprietary materials are prohibited, except as permitted by applicable law or GitHub's Terms of Service.

All original intellectual property and commercial rights are exclusively reserved by MNCDeveloper.

For licensing inquiries or usage permissions, please contact MNCDeveloper.

For complete licensing terms, refer to the [LICENSE](LICENSE) file.
