import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/providers/repository_providers.dart';
import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_progress.dart';
import '../controllers/learn_controller.dart';
import '../localization/learn_localization_x.dart';
import '../widgets/stroke_demonstration_player.dart';
import '../widgets/practice_canvas.dart';

/// Interactive Step-by-Step Lesson Viewer (Feature-08B-1).
///
/// Consumes lesson data to provide a guided drawing experience.
class LessonViewerPage extends ConsumerStatefulWidget {
  const LessonViewerPage({
    required this.lessonId,
    super.key,
  });

  final String lessonId;

  @override
  ConsumerState<LessonViewerPage> createState() => _LessonViewerPageState();
}

class _LessonViewerPageState extends ConsumerState<LessonViewerPage> {
  int _currentStepIndex = 0;
  bool _isInitialized = false;
  LessonProgress? _progress;
  Timer? _saveTimer;
  final GlobalKey<PracticeCanvasState> _practiceCanvasKey = GlobalKey<PracticeCanvasState>();

  @override
  void initState() {
    super.initState();
    _loadInitialProgress();
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadInitialProgress() async {
    final repository = ref.read(RepositoryProviders.learnRepository);
    final progress = await repository.getProgress(widget.lessonId);
    
    if (mounted) {
      setState(() {
        _progress = progress;
        // If completed, start from step 1 (0), otherwise resume
        _currentStepIndex = progress.completed ? 0 : progress.lastStepIndex;
        _isInitialized = true;
      });

      // Load initial strokes after first build
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _practiceCanvasKey.currentState?.loadStrokes(
            _progress?.practiceStrokes[_currentStepIndex],
          );
        }
      });
    }
  }

  void _onDrawingChanged() {
    setState(() {});
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        _saveCurrentProgress();
      }
    });
  }

  void _saveCurrentProgress() {
    final currentStrokes = _practiceCanvasKey.currentState?.getStrokes() ?? [];
    final updatedStrokes = Map<int, List<List<double>>>.from(_progress?.practiceStrokes ?? {});
    updatedStrokes[_currentStepIndex] = currentStrokes;

    final updatedProgress = (_progress ??
            LessonProgress(
              lessonId: widget.lessonId,
              completed: false,
              lastActivityAt: DateTime.now(),
            ))
        .copyWith(
      lastActivityAt: DateTime.now(),
      practiceStrokes: updatedStrokes,
    );

    ref.read(RepositoryProviders.learnRepository).setProgress(updatedProgress);
    _progress = updatedProgress;
    
    // Refresh only the necessary provider
    ref.invalidate(lessonProgressProvider(widget.lessonId));
    // Refreshed periodically or on step change to avoid heavy UI jumps
    ref.invalidate(continueLearningProvider);
    ref.invalidate(learningSummaryProvider);
  }

  void _onStepChanged(int newIndex, Lesson lesson) {
    if (newIndex > _currentStepIndex) {
      // Moving forward: check if practiced
      if (_practiceCanvasKey.currentState?.isEmpty ?? true) {
        _showHint();
        return;
      }
    }

    // Capture strokes for current step
    final currentStrokes = _practiceCanvasKey.currentState?.getStrokes() ?? [];
    final updatedStrokes = Map<int, List<List<double>>>.from(_progress?.practiceStrokes ?? {});
    updatedStrokes[_currentStepIndex] = currentStrokes;

    final updatedProgress = (_progress ??
            LessonProgress(
              lessonId: widget.lessonId,
              completed: false,
              lastActivityAt: DateTime.now(),
            ))
        .copyWith(
      lastStepIndex: newIndex,
      lastActivityAt: DateTime.now(),
      practiceStrokes: updatedStrokes,
    );

    ref.read(RepositoryProviders.learnRepository).setProgress(updatedProgress);

    setState(() {
      _progress = updatedProgress;
      _currentStepIndex = newIndex;
    });

    // Load strokes for the new step
    _practiceCanvasKey.currentState?.loadStrokes(updatedProgress.practiceStrokes[newIndex]);

    // Refresh providers
    ref.invalidate(continueLearningProvider);
    ref.invalidate(lessonProgressProvider(widget.lessonId));
    ref.invalidate(learningSummaryProvider);
  }

  Future<void> _onFinish(Lesson lesson) async {
    final currentStrokes = _practiceCanvasKey.currentState?.getStrokes() ?? [];
    if (currentStrokes.isEmpty) {
      _showHint();
      return;
    }

    final updatedStrokes = Map<int, List<List<double>>>.from(_progress?.practiceStrokes ?? {});
    updatedStrokes[_currentStepIndex] = currentStrokes;

    final updatedProgress = (_progress ??
            LessonProgress(
              lessonId: widget.lessonId,
              completed: false,
              lastActivityAt: DateTime.now(),
            ))
        .copyWith(
      completed: true,
      lastStepIndex: lesson.steps.length - 1,
      completedAt: DateTime.now(),
      lastActivityAt: DateTime.now(),
      practiceStrokes: updatedStrokes,
    );

    await ref.read(RepositoryProviders.learnRepository).setProgress(updatedProgress);

    // Refresh providers
    ref.invalidate(continueLearningProvider);
    ref.invalidate(lessonProgressProvider(widget.lessonId));
    ref.invalidate(learningSummaryProvider);

    if (mounted) {
      context.pushReplacementNamed(
        'lesson_completion',
        pathParameters: {'lessonId': widget.lessonId},
      );
    }
  }

  void _showHint() {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.learnTryDrawingHint, style: KdsTypography.bodySmall.copyWith(color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(KdsSpacing.md),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!_isInitialized) {
      return AuroraScaffold(body: AppLoadingView(label: l10n.learnResuming));
    }

    final lessonAsync = ref.watch(lessonProvider(widget.lessonId));

    return AuroraScaffold(
      body: lessonAsync.when(
        data: (lesson) => _buildContent(context, lesson, l10n),
        loading: () => AppLoadingView(label: l10n.learnPreparing),
        error: (e, __) => AppErrorView(
          title: l10n.learnErrorNotFound,
          message: e.toString(),
          onRetry: () => ref.refresh(lessonProvider(widget.lessonId)),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Lesson lesson, AppLocalizations l10n) {
    final steps = lesson.steps;
    if (steps.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(l10n.learnNoSteps),
              const SizedBox(height: KdsSpacing.md),
              AuroraButton(label: l10n.commonBack, onPressed: () => context.pop()),
            ],
          ),
        );
    }

    final currentStep = steps[_currentStepIndex];
    final isFirstStep = _currentStepIndex == 0;
    final isLastStep = _currentStepIndex == steps.length - 1;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: () => context.pop(),
              tooltip: l10n.learnExitTooltip,
            ),
            const SizedBox(width: KdsSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.lessonTitle(lesson.id),
                    style: KdsTypography.label.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    l10n.learnProgressStep(_currentStepIndex + 1, steps.length),
                    style: KdsTypography.titleSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        
        const SizedBox(height: KdsSpacing.lg),

        // Progress Bar
        ClipRRect(
          borderRadius: KdsRadius.pillRadius,
          child: LinearProgressIndicator(
            value: (_currentStepIndex + 1) / steps.length,
            minHeight: 6,
            backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          ),
        ),

        const SizedBox(height: KdsSpacing.xl),

        // Step Content
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Illustration Card (Feature-08B-2: Animated Demonstration)
                ResponsiveImageContainer(
                  aspectRatio: 1.1,
                  maxWidth: 600,
                  child: AuroraGlassSurface(
                    padding: const EdgeInsets.all(KdsSpacing.md),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                           BoxShadow(
                             color: Colors.black.withValues(alpha: 0.05),
                             blurRadius: 10,
                             offset: const Offset(0, 4),
                           ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: currentStep.demonstration != null
                            ? StrokeDemonstrationPlayer(
                                key: ValueKey('demo_${currentStep.stepNumber}'),
                                demonstration: currentStep.demonstration!,
                              )
                            : (currentStep.illustrationAsset != null 
                                ? Image.asset(currentStep.illustrationAsset!, fit: BoxFit.contain)
                                : _buildIllustrationFallback(colorScheme, l10n)),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: KdsSpacing.xl),

                // Title & Instructions
                Text(l10n.stepTitle(lesson.id, currentStep.stepNumber), style: KdsTypography.headline),
                const SizedBox(height: KdsSpacing.sm),
                Text(
                  l10n.stepInstruction(lesson.id, currentStep.stepNumber),
                  style: KdsTypography.body.copyWith(
                    fontSize: 18,
                    height: 1.4,
                  ),
                ),

                // Tip (Optional)
                if (l10n.stepTip(lesson.id, currentStep.stepNumber) != null || currentStep.tip != null) ...[
                  const SizedBox(height: KdsSpacing.xl),
                  Container(
                    padding: const EdgeInsets.all(KdsSpacing.md),
                    decoration: BoxDecoration(
                      color: colorScheme.secondary.withValues(alpha: 0.1),
                      borderRadius: KdsRadius.lgRadius,
                      border: Border.all(
                        color: colorScheme.secondary.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.lightbulb_outline_rounded, color: colorScheme.secondary, size: 24),
                        const SizedBox(width: KdsSpacing.md),
                        Expanded(
                          child: Text(
                            l10n.stepTip(lesson.id, currentStep.stepNumber) ?? currentStep.tip!,
                            style: KdsTypography.bodySmall.copyWith(
                              color: colorScheme.onSurface.withValues(alpha: 0.8),
                              fontStyle: FontStyle.italic,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: KdsSpacing.xxl),

                // Practice Section (Phase 8B-6)
                Text(l10n.learnNowYouTry, style: KdsTypography.titleSmall.copyWith(color: colorScheme.primary)),
                const SizedBox(height: KdsSpacing.xs),
                Text(
                  l10n.stepPracticePrompt(lesson.id, currentStep.stepNumber),
                  style: KdsTypography.body.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: KdsSpacing.md),

                // Practice Canvas
                ResponsiveImageContainer(
                  aspectRatio: 1.2,
                  maxWidth: 600,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: PracticeCanvas(
                            key: _practiceCanvasKey,
                            onDrawingChanged: _onDrawingChanged,
                          ),
                        ),
                        // Clear/Retry Button (Subtle overlay)
                        _buildClearButton(colorScheme, l10n),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: KdsSpacing.xxl),
              ],
            ),
          ),
        ),

        const SizedBox(height: KdsSpacing.lg),

        // Navigation Footer
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (!isFirstStep)
              AuroraOutlinedButton(
                label: l10n.learnPreviousStep,
                onPressed: () => _onStepChanged(_currentStepIndex - 1, lesson),
              )
            else
              const SizedBox(width: 120), // Placeholder to keep Next/Finish consistent
            
            if (isLastStep)
              AuroraButton(
                label: l10n.learnFinish,
                onPressed: () => _onFinish(lesson),
                gradient: true,
              )
            else
              AuroraButton(
                label: l10n.learnNextStep,
                onPressed: () => _onStepChanged(_currentStepIndex + 1, lesson),
                gradient: true,
              ),
          ],
        ),
        const SizedBox(height: KdsSpacing.md),
      ],
    );
  }

  Widget _buildIllustrationFallback(ColorScheme colorScheme, AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: 64,
            color: colorScheme.primary.withValues(alpha: 0.1),
          ),
          const SizedBox(height: KdsSpacing.sm),
          Text(
            l10n.learnIllustrationSoon,
            style: KdsTypography.caption.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClearButton(ColorScheme colorScheme, AppLocalizations l10n) {
    if (_practiceCanvasKey.currentState?.isEmpty ?? true) {
      return const SizedBox.shrink();
    }

    return Positioned(
      top: 8,
      right: 8,
      child: IconButton(
        icon: const Icon(Icons.refresh_rounded),
        onPressed: () => _practiceCanvasKey.currentState?.clear(),
        tooltip: l10n.learnClearPracticeTooltip,
        style: IconButton.styleFrom(
          backgroundColor: colorScheme.surface.withValues(alpha: 0.8),
          foregroundColor: colorScheme.primary,
        ),
      ),
    );
  }
}
