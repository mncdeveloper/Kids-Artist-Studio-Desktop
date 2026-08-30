import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../../../app/navigation/navigation_controller.dart';
import '../../../../core/services/export_service.dart';
import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../application/state/drawing_state.dart';
import '../controllers/drawing_controller.dart';
import '../widgets/drawing_canvas.dart';
import '../widgets/drawing_toolbar.dart';
import '../widgets/unsaved_changes_dialog.dart';

/// Drawing Workspace (Feature-03).
///
/// The main drawing surface for children. Integrates the [DrawingCanvas] and
/// [DrawingToolbar]. Coordinates the initial load and handles error states.
class DrawingPage extends ConsumerStatefulWidget {
  const DrawingPage({super.key});

  @override
  ConsumerState<DrawingPage> createState() => _DrawingPageState();
}

class _DrawingPageState extends ConsumerState<DrawingPage> {
  final GlobalKey _canvasKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeDrawing();
    });
  }

  void _initializeDrawing() {
    final state = ref.read(drawingControllerProvider);
    if (state.canvas != null) return;
    
    // Phase 7D-5B: Initial entry always starts fresh
    ref.read(drawingControllerProvider.notifier).startNewSession();
  }

  Future<void> _performExitFlow() async {
    final state = ref.read(drawingControllerProvider);
    final controller = ref.read(drawingControllerProvider.notifier);
    
    if (state.isDirty) {
      final choice = await showDrawingSaveDialog(
        context: context, 
        isExistingArtwork: state.originalArtworkId != null,
      );
      
      if (choice == DrawingSaveDecision.cancel || choice == null) return;
      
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
    
    if (mounted) {
      final originIndex = state.navigationOrigin == DrawingNavigationOrigin.gallery 
          ? AppTab.gallery.index 
          : AppTab.studio.index;
      ref.read(navigationControllerProvider.notifier).changeTab(originIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(drawingControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    // Phase 7D-5B: Intercept tab changes to ensure a fresh session when entering Draw via nav bar.
    ref.listen(navigationControllerProvider, (previous, next) {
      if (next == AppTab.draw.index && previous != AppTab.draw.index) {
        final state = ref.read(drawingControllerProvider);
        // Only start new if we aren't ALREADY loading a specific existing artwork (from Studio/Gallery)
        if (!state.isLoading && (state.originalArtworkId == null || state.originalArtworkId == 'current-draft')) {
           ref.read(drawingControllerProvider.notifier).startNewSession();
        }
      }
    });

    // Tool Selection Feedback (Feature-05.1.1)
    ref.listen(drawingControllerProvider.select((s) => s.selectedTool), (previous, next) {
      if (previous != null && previous != next) {
        final l10n = AppLocalizations.of(context)!;
        final label = _toolLabel(next, l10n);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.drawSelectedFeedback(label)),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
            width: 200,
          ),
        );
      }
    });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _performExitFlow();
      },
      child: Shortcuts(
        shortcuts: <ShortcutActivator, Intent>{
          const SingleActivator(LogicalKeyboardKey.keyZ, control: true): const UndoIntent(),
          const SingleActivator(LogicalKeyboardKey.keyY, control: true): const RedoIntent(),
          const SingleActivator(LogicalKeyboardKey.keyZ, control: true, shift: true): const RedoIntent(),
          const SingleActivator(LogicalKeyboardKey.keyS, control: true): const SaveIntent(),
          const SingleActivator(LogicalKeyboardKey.escape): const CancelIntent(),
        },
        child: Actions(
          actions: <Type, Action<Intent>>{
            UndoIntent: CallbackAction<UndoIntent>(onInvoke: (_) => ref.read(drawingControllerProvider.notifier).undo()),
            RedoIntent: CallbackAction<RedoIntent>(onInvoke: (_) => ref.read(drawingControllerProvider.notifier).redo()),
            SaveIntent: CallbackAction<SaveIntent>(onInvoke: (_) => _handleShortcutSave(ref)),
            CancelIntent: CallbackAction<CancelIntent>(onInvoke: (_) => _performExitFlow()),
          },
          child: Focus(
            autofocus: true,
            child: AuroraScaffold(
              padding: EdgeInsets.zero,
              body: Stack(
                children: [
                  // The Drawing Area (Takes full screen behind UI)
                  Positioned.fill(
                    child: Container(
                      color: Theme.of(context).colorScheme.surface,
                      child: RepaintBoundary(
                        key: _canvasKey,
                        child: const DrawingCanvas(),
                      ),
                    ),
                  ),

                  // Main UI Overlay
                  Positioned.fill(
                    child: Column(
                      children: [
                        // Top Header (AppBar style)
                        Container(
                          width: double.infinity,
                          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
                          padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.sm),
                          child: SafeArea(
                            bottom: false,
                            child: _PremiumHeader(
                              canvasKey: _canvasKey,
                              onExit: _performExitFlow,
                            ),
                          ),
                        ),

                        const Spacer(),

                        // Error Overlay
                        if (state.hasError)
                          Expanded(
                            child: Container(
                              color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
                              child: AppErrorView(
                                title: l10n.galleryErrorTitle,
                                message: state.error?.message,
                                onRetry: _initializeDrawing,
                              ),
                            ),
                          ),

                        // Initial Loading Overlay
                        if (state.isLoading && state.canvas == null)
                          Expanded(
                            child: AppLoadingView(label: l10n.drawStatusSaving), 
                          ),

                        // Bottom UI (Toolbar + Context Panel) - Floating
                        Padding(
                          padding: const EdgeInsets.only(
                            left: KdsSpacing.md,
                            right: KdsSpacing.md,
                            bottom: KdsSpacing.lg, // Reduced padding as bottom nav is hidden
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 800),
                              child: const DrawingToolbar(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleShortcutSave(WidgetRef ref) async {
    final state = ref.read(drawingControllerProvider);
    final controller = ref.read(drawingControllerProvider.notifier);
    final exportService = ref.read(exportServiceProvider);

    if (state.isSaving || state.canvas == null) return;

    // Trigger existing save logic from Phase 1
    final bytes = await exportService.capturePng(_canvasKey);
    if (bytes != null) {
      final filename = exportService.generateFilename();
      try {
        await exportService.saveToGallery(bytes, name: filename);
      } catch (e) {
        if (mounted) {
          AuroraSnackBar.show(
            context,
            message: AppLocalizations.of(context)!.exportError,
            variant: AuroraSnackBarVariant.error,
          );
        }
      }
    }
  }
}

class UndoIntent extends Intent { const UndoIntent(); }
class RedoIntent extends Intent { const RedoIntent(); }
class SaveIntent extends Intent { const SaveIntent(); }
class CancelIntent extends Intent { const CancelIntent(); }

class _PremiumHeader extends ConsumerWidget {
  const _PremiumHeader({
    required this.canvasKey,
    required this.onExit,
  });

  final GlobalKey canvasKey;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(drawingControllerProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    return Row(
      children: [
        IconButton(
          icon: Icon(Icons.close_rounded, color: theme.colorScheme.onSurface),
          onPressed: onExit,
          tooltip: l10n.exitAction,
          iconSize: 28,
          padding: const EdgeInsets.all(12),
          constraints: const BoxConstraints(minWidth: 56, minHeight: 56),
        ),
        const SizedBox(width: KdsSpacing.xs),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: KdsTypography.headline.copyWith(
                  color: theme.colorScheme.onSurface,
                  height: 1.1,
                  fontSize: 18,
                ),
              ),
              Text(
                l10n.drawCreativeCanvas,
                style: KdsTypography.caption.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  letterSpacing: 0.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(width: KdsSpacing.sm),
        _AppBarSaveStatus(
          isSaving: state.isSaving,
          isDirty: state.isDirty,
          hasError: state.hasError,
        ),
      ],
    );
  }
}

String _toolLabel(DrawingTool tool, AppLocalizations l10n) {
  switch (tool) {
    case DrawingTool.brush: return l10n.drawToolBrush;
    case DrawingTool.eraser: return l10n.drawToolEraser;
    case DrawingTool.shapes: return l10n.drawToolShapes;
    case DrawingTool.stamps: return l10n.drawToolStamps;
    case DrawingTool.stickers: return l10n.drawToolStickers;
    case DrawingTool.background: return l10n.drawActionCanvas;
    case DrawingTool.fill: return l10n.drawToolFill;
    case DrawingTool.text: return l10n.drawToolText;
  }
}

class _AppBarSaveStatus extends StatelessWidget {
  const _AppBarSaveStatus({
    required this.isSaving,
    required this.isDirty,
    required this.hasError,
  });

  final bool isSaving;
  final bool isDirty;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (hasError) {
      return AuroraBadge(
        key: const Key('save_indicator_error'),
        label: l10n.drawStatusError,
        variant: AuroraBadgeVariant.error,
        icon: Icons.error_outline,
      );
    }

    if (isSaving) {
      return AuroraBadge(
        key: const Key('saving_indicator'),
        label: l10n.drawStatusSaving,
        variant: AuroraBadgeVariant.info,
        isSpinning: true,
      );
    }

    if (isDirty) {
      return AuroraBadge(
        key: const Key('unsaved_indicator'),
        label: l10n.drawStatusUnsaved,
        variant: AuroraBadgeVariant.info,
        icon: Icons.fiber_manual_record,
      );
    }

    return AuroraBadge(
      key: const Key('saved_indicator'),
      label: l10n.drawStatusSaved,
      variant: AuroraBadgeVariant.success,
      icon: Icons.check_circle_outline,
    );
  }
}
