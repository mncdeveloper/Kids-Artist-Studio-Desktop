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

/// Page showing detailed overview of a specific lesson (Feature-08A-3).
class LessonDetailsPage extends ConsumerWidget {
  const LessonDetailsPage({
    required this.lessonId,
    super.key,
  });

  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final lessonAsync = ref.watch(lessonProvider(lessonId));
    final progressAsync = ref.watch(lessonProgressProvider(lessonId));

    return AuroraScaffold(
      body: lessonAsync.when(
        data: (lesson) => progressAsync.when(
          data: (progress) => _buildContent(context, ref, lesson, progress, l10n),
          loading: () => AppLoadingView(label: l10n.learnLoadingProgress),
          error: (e, __) => Center(child: Text('Error: $e')),
        ),
        loading: () => AppLoadingView(label: l10n.learnLoadingDetails),
        error: (e, __) => AppErrorView(
          title: l10n.learnErrorNotFound,
          message: e.toString(),
          onRetry: () => ref.refresh(lessonProvider(lessonId)),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, Lesson lesson, LessonProgress progress, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(vertical: KdsSpacing.sm),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: () => context.pop(),
                ),
                const Spacer(),
                Text(l10n.learnOverviewTitle, style: KdsTypography.title),
                const Spacer(),
                const SizedBox(width: 48), // Balance for back button
              ],
            ),
          ),
          
          const SizedBox(height: KdsSpacing.lg),

          ResponsiveImageContainer(
            aspectRatio: 1.2,
            maxWidth: 600,
            child: AuroraGlassSurface(
              padding: const EdgeInsets.all(KdsSpacing.md),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (lesson.thumbnailAsset != null)
                        Image.asset(lesson.thumbnailAsset!, fit: BoxFit.contain)
                      else
                        Center(
                          child: Icon(
                            Icons.brush_outlined,
                            size: 80,
                            color: colorScheme.primary.withValues(alpha: 0.1),
                          ),
                        ),
                      
                      if (progress.completed)
                        Positioned(
                          top: 16,
                          right: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.greenAccent,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: KdsShadows.subtle,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.check_circle_rounded, size: 16, color: Colors.white),
                                const SizedBox(width: 4),
                                Text(
                                  l10n.learnStatusCompleted,
                                  style: KdsTypography.caption.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: KdsSpacing.xl),

          // Title & Info
          Text(l10n.lessonTitle(lesson.id), style: KdsTypography.display),
          const SizedBox(height: KdsSpacing.sm),
          
          Row(
            children: [
              _InfoBadge(label: _difficultyLabel(lesson.difficulty, l10n), icon: Icons.bolt_rounded),
              const SizedBox(width: KdsSpacing.md),
              _InfoBadge(label: l10n.learnDuration(lesson.estimatedMinutes), icon: Icons.timer_outlined),
              const SizedBox(width: KdsSpacing.md),
              _InfoBadge(label: l10n.learnStepCount(lesson.steps.length), icon: Icons.list_alt_rounded),
            ],
          ),

          if (progress.status == LessonStatus.inProgress) ...[
             const SizedBox(height: KdsSpacing.lg),
             Container(
               padding: const EdgeInsets.all(KdsSpacing.md),
               decoration: BoxDecoration(
                 color: colorScheme.primary.withValues(alpha: 0.05),
                 borderRadius: BorderRadius.circular(16),
                 border: Border.all(color: colorScheme.primary.withValues(alpha: 0.1)),
               ),
               child: Row(
                 children: [
                   Icon(Icons.auto_awesome_rounded, color: colorScheme.primary, size: 20),
                   const SizedBox(width: KdsSpacing.sm),
                   Text(
                     l10n.learnCompletionSummary(progress.lastStepIndex + 1, lesson.steps.length),
                     style: KdsTypography.bodySmall.copyWith(color: colorScheme.primary, fontWeight: FontWeight.bold),
                   ),
                 ],
               ),
             ),
          ] else if (progress.status == LessonStatus.notStarted) ...[
             const SizedBox(height: KdsSpacing.lg),
             Text(
               l10n.learnStatusNotStarted,
               style: KdsTypography.caption.copyWith(
                 color: colorScheme.onSurface.withValues(alpha: 0.5),
                 fontWeight: FontWeight.bold,
               ),
             ),
          ],

          const SizedBox(height: KdsSpacing.xl),

          // Description
          Text(l10n.learnWhatYoullLearn, style: KdsTypography.titleSmall),
          const SizedBox(height: KdsSpacing.xs),
          Text(
            l10n.lessonDescription(lesson.id),
            style: KdsTypography.body.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),

          const SizedBox(height: KdsSpacing.xxl),

          // CTA
          Center(
            child: AuroraButton(
              label: switch (progress.status) {
                LessonStatus.completed => l10n.learnPracticeAgain,
                LessonStatus.inProgress => l10n.learnContinueLesson,
                LessonStatus.notStarted => l10n.learnStartLesson,
              },
              onPressed: () async {
                if (progress.status == LessonStatus.completed) {
                  final repository = ref.read(RepositoryProviders.learnRepository);
                  await repository.resetProgress(lessonId);
                  ref.invalidate(continueLearningProvider);
                  ref.invalidate(lessonProgressProvider(lessonId));
                  ref.invalidate(learningSummaryProvider);
                }

                if (context.mounted) {
                  context.pushNamed(
                    'lesson_viewer',
                    pathParameters: {'lessonId': lesson.id},
                  );
                }
              },
              gradient: true,
              size: AuroraButtonSize.large,
            ),
          ),
          
          const SizedBox(height: KdsSpacing.xxl),
        ],
      ),
    );
  }

  String _difficultyLabel(LessonDifficulty difficulty, AppLocalizations l10n) {
    switch (difficulty) {
      case LessonDifficulty.easy: return l10n.learnDifficultyEasy;
      case LessonDifficulty.medium: return l10n.learnDifficultyMedium;
      case LessonDifficulty.advanced: return l10n.learnDifficultyAdvanced;
    }
  }
}

class _PlaceholderIllustration extends StatelessWidget {
  const _PlaceholderIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: Icon(
          Icons.brush_outlined,
          size: 80,
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
        ),
      ),
    );
  }
}

class _InfoBadge extends StatelessWidget {
  const _InfoBadge({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.xs),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: KdsRadius.pillRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorScheme.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: KdsTypography.caption.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
