import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The five root-level tabs hosted by [AppShell], in bottom-navigation
/// order. Indices match `AppTab.values.indexOf(tab)`.
enum AppTab { studio, draw, learn, gallery, settings }

/// Tracks which root-level tab is active.
///
/// Foundation-level state only (ETS-04 scope): holds the current index,
/// lets it be changed, and exposes a [restore] hook for setting it
/// directly (e.g. from a future deep link or persisted last-tab value).
/// No persistence is wired up yet — that belongs to a Settings/Hive
/// milestone, not this architecture-only one.
class NavigationController extends Notifier<int> {
  @override
  int build() => AppTab.studio.index;

  /// Switches to the tab at [index]. Out-of-range values are ignored
  /// rather than throwing, since this is driven by UI taps.
  void changeTab(int index) {
    if (index < 0 || index >= AppTab.values.length) return;
    state = index;
  }

  /// Explicitly sets the active tab — distinct from [changeTab] only in
  /// intent (restoring a previously-known tab vs. responding to a fresh
  /// user tap). Both currently just assign [state]; kept separate so a
  /// future persistence layer has an obvious single call site to hook
  /// into for "restore last tab on launch".
  void restore(int index) => changeTab(index);
}

final navigationControllerProvider =
    NotifierProvider<NavigationController, int>(NavigationController.new);
