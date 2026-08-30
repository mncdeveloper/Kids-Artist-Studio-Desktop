import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../features/drawing/presentation/pages/drawing_page.dart';
import '../../features/gallery/presentation/pages/gallery_page.dart';
import '../../features/learn/presentation/pages/learn_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/settings/presentation/controllers/settings_controller.dart';
import '../../features/studio/presentation/pages/studio_page.dart';
import '../../features/drawing/presentation/controllers/drawing_controller.dart';
import '../../features/drawing/presentation/widgets/unsaved_changes_dialog.dart';
import '../../kds/kds.dart';
import 'navigation_controller.dart';

/// Root application shell: hosts the five top-level tabs (Studio, Draw,
/// Learn, Gallery, Settings) behind a single bottom navigation bar.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  Timer? _usageTimer;

  @override
  void initState() {
    super.initState();
    _startUsageTimer();
  }

  @override
  void dispose() {
    _usageTimer?.cancel();
    super.dispose();
  }

  void _startUsageTimer() {
    _usageTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (mounted) {
        ref.read(settingsControllerProvider.notifier).recordUsageTime(30);
      }
    });
  }

  static const _tabs = <_TabSpec>[
    _TabSpec(
      labelGetter: _getNavStudio,
      icon: Icons.auto_awesome_outlined,
      selectedIcon: Icons.auto_awesome,
    ),
    _TabSpec(
      labelGetter: _getNavDraw,
      icon: Icons.brush_outlined,
      selectedIcon: Icons.brush,
    ),
    _TabSpec(
      labelGetter: _getNavLearn,
      icon: Icons.school_outlined,
      selectedIcon: Icons.school,
    ),
    _TabSpec(
      labelGetter: _getNavGallery,
      icon: Icons.photo_library_outlined,
      selectedIcon: Icons.photo_library,
    ),
    _TabSpec(
      labelGetter: _getNavSettings,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
    ),
  ];

  static String _getNavStudio(AppLocalizations l10n) => l10n.navStudio;
  static String _getNavDraw(AppLocalizations l10n) => l10n.navDraw;
  static String _getNavLearn(AppLocalizations l10n) => l10n.navLearn;
  static String _getNavGallery(AppLocalizations l10n) => l10n.navGallery;
  static String _getNavSettings(AppLocalizations l10n) => l10n.navSettings;

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(navigationControllerProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        
        // If we are on the Drawing tab, its own PopScope handles back.
        // We must not show the app-exit dialog here to avoid dual popups.
        if (currentIndex == AppTab.draw.index) {
          return;
        }

        // Accidental Exit Protection (Requirement 5)
        final exitConfirmed = await _showExitConfirmation(context);
        if (exitConfirmed && context.mounted) {
          await SystemNavigator.pop();
        }
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 900;
          final showNavigation = currentIndex != AppTab.draw.index;

          return Scaffold(
            extendBody: true, // Allow body to flow under the floating nav bar
            body: Row(
              children: [
                // Sidebar for Desktop
                if (isDesktop && showNavigation)
                  _DesktopSidebar(
                    currentIndex: currentIndex,
                    tabs: _tabs,
                    onTabSelected: (i) => _onTabSelected(context, ref, i),
                  ),
                
                Expanded(
                  child: Stack(
                    children: [
                      IndexedStack(
                        index: currentIndex,
                        children: const [
                          StudioPage(),
                          DrawingPage(),
                          LearnPage(),
                          GalleryPage(),
                          SettingsPage(),
                        ],
                      ),
                      
                      // Floating Glass Bottom Navigation (Mobile Only)
                      if (!isDesktop && showNavigation)
                        Positioned(
                          left: KdsSpacing.md,
                          right: KdsSpacing.md,
                          bottom: KdsSpacing.md,
                          child: SafeArea(
                            child: AuroraGlassSurface(
                              borderRadius: KdsRadius.xlRadius,
                              padding: const EdgeInsets.symmetric(vertical: KdsSpacing.xs, horizontal: KdsSpacing.xs),
                              showBlur: false, // Performance: Disable blur in fixed nav bar
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  for (int i = 0; i < _tabs.length; i++)
                                    _NavBarItem(
                                      spec: _tabs[i],
                                      isSelected: currentIndex == i,
                                      onTap: () => _onTabSelected(context, ref, i),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<bool> _showExitConfirmation(BuildContext context) async {
    bool confirmed = false;
    final l10n = AppLocalizations.of(context)!;
    await AuroraDialog.show(
      context,
      title: l10n.exitTitle,
      message: l10n.exitMessage,
      confirmLabel: l10n.exitAction,
      cancelLabel: l10n.exitStay,
      onConfirm: () {
        confirmed = true;
        Navigator.of(context).pop();
      },
    );
    return confirmed;
  }

  Future<void> _onTabSelected(BuildContext context, WidgetRef ref, int index) async {
    final currentIndex = ref.read(navigationControllerProvider);
    if (currentIndex == index) return;

    final drawingState = ref.read(drawingControllerProvider);

    // Unsaved Changes Guard (Requirement 6)
    if (currentIndex == AppTab.draw.index && drawingState.isDirty) {
      final choice = await showDrawingSaveDialog(
        context: context,
        isExistingArtwork: drawingState.originalArtworkId != null,
      );
      
      if (choice == DrawingSaveDecision.cancel || choice == null) return;

      final controller = ref.read(drawingControllerProvider.notifier);
      switch (choice) {
        case DrawingSaveDecision.save:
        case DrawingSaveDecision.saveAsNew:
          await controller.saveAsNew();
          break;
        case DrawingSaveDecision.update:
          await controller.updateDrawing();
          break;
        case DrawingSaveDecision.discard:
          controller.discard();
          break;
        default: break;
      }
    }
    
    // Phase 7D-5F: When entering the 'Draw' tab normally (not from Gallery/Studio load),
    // ensure we start a fresh session. We check !isLoading as a proxy for 'explicit load in progress'.
    if (index == AppTab.draw.index && !ref.read(drawingControllerProvider).isLoading) {
      ref.read(drawingControllerProvider.notifier).startNewSession();
    }

    ref.read(navigationControllerProvider.notifier).changeTab(index);
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.spec,
    required this.isSelected,
    required this.onTap,
  });

  final _TabSpec spec;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isSelected ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.6);

    return InkWell(
      onTap: onTap,
      borderRadius: KdsRadius.circleRadius,
      child: AnimatedContainer(
        duration: KdsDurations.fast,
        padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm, vertical: KdsSpacing.sm),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary.withValues(alpha: 0.12) : Colors.transparent,
          borderRadius: KdsRadius.pillRadius,
          boxShadow: isSelected ? [
            BoxShadow(
              color: colorScheme.primary.withValues(alpha: 0.2),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ] : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              duration: KdsDurations.fast,
              scale: isSelected ? 1.15 : 1.0,
              child: Icon(
                isSelected ? spec.selectedIcon : spec.icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              spec.labelGetter(AppLocalizations.of(context)!),
              style: KdsTypography.caption.copyWith(
                color: color,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabSpec {
  const _TabSpec({
    required this.labelGetter,
    required this.icon,
    required this.selectedIcon,
  });

  final String Function(AppLocalizations) labelGetter;
  final IconData icon;
  final IconData selectedIcon;
}

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.currentIndex,
    required this.tabs,
    required this.onTabSelected,
  });

  final int currentIndex;
  final List<_TabSpec> tabs;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 100,
      height: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: KdsSpacing.lg, horizontal: KdsSpacing.xs),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          right: BorderSide(
            color: colorScheme.onSurface.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        right: false,
        child: Column(
          children: [
            // App Logo Placeholder for Sidebar
            Padding(
              padding: const EdgeInsets.only(bottom: KdsSpacing.xl),
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  gradient: KdsGradients.auroraHero,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.palette_rounded, color: Colors.white, size: 28),
              ),
            ),
            
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < tabs.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: KdsSpacing.xs),
                      child: _SidebarItem(
                        spec: tabs[i],
                        isSelected: currentIndex == i,
                        onTap: () => onTabSelected(i),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.spec,
    required this.isSelected,
    required this.onTap,
  });

  final _TabSpec spec;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isSelected ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.6);

    return Tooltip(
      message: spec.labelGetter(AppLocalizations.of(context)!),
      child: InkWell(
        onTap: onTap,
        borderRadius: KdsRadius.mdRadius,
        child: AnimatedContainer(
          duration: KdsDurations.fast,
          width: 72,
          padding: const EdgeInsets.symmetric(vertical: KdsSpacing.md),
          decoration: BoxDecoration(
            color: isSelected ? colorScheme.primary.withValues(alpha: 0.12) : Colors.transparent,
            borderRadius: KdsRadius.lgRadius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                duration: KdsDurations.fast,
                scale: isSelected ? 1.15 : 1.0,
                child: Icon(
                  isSelected ? spec.selectedIcon : spec.icon,
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                spec.labelGetter(AppLocalizations.of(context)!),
                textAlign: TextAlign.center,
                style: KdsTypography.caption.copyWith(
                  color: color,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
