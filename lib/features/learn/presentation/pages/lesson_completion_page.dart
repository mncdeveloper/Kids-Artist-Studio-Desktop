import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/generated/app_localizations.dart';
import '../../../../app/providers/repository_providers.dart';
import '../../../../kds/kds.dart';
import '../../domain/entities/lesson.dart';
import '../../domain/entities/lesson_progress.dart';
import '../controllers/learn_controller.dart';
import '../localization/learn_localization_x.dart';

/// Celebration screen shown after completing a lesson (Phase 8B-7).
class LessonCompletionPage extends ConsumerWidget {
  const LessonCompletionPage({
    required this.lessonId,
    super.key,
  });

  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final lessonAsync = ref.watch(lessonProvider(lessonId));

    return AuroraScaffold(
      body: lessonAsync.when(
        data: (lesson) => _buildContent(context, ref, lesson, l10n),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, __) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, Lesson lesson, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.xl, vertical: KdsSpacing.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Celebration Icon/Graphic
              Text('🎉', style: const TextStyle(fontSize: 80))
                  .animate()
                  .scale(duration: 600.ms, curve: Curves.elasticOut)
                  .fadeIn(duration: 400.ms),
              
              const SizedBox(height: KdsSpacing.lg),

              Text(
                l10n.learnGreatJob,
                style: KdsTypography.display.copyWith(color: colorScheme.primary),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
              
              const SizedBox(height: KdsSpacing.md),

              Text(
                l10n.learnYouFinished,
                style: KdsTypography.titleSmall,
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 300.ms),
              
              Text(
                l10n.lessonTitle(lesson.id),
                style: KdsTypography.title.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: KdsSpacing.xl),

              // Lesson Artwork
              Container(
                height: 160,
                width: 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: KdsShadows.medium,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: lesson.thumbnailAsset != null
                      ? Image.asset(lesson.thumbnailAsset!, fit: BoxFit.contain)
                      : const Icon(Icons.brush_outlined, size: 64, color: Colors.grey),
                ),
              ).animate().scale(delay: 500.ms, duration: 500.ms, curve: Curves.easeOutBack),

              const SizedBox(height: KdsSpacing.xl),

              Text(
                l10n.learnCompletionSummary(lesson.steps.length, lesson.steps.length),
                style: KdsTypography.body.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 700.ms),

              const SizedBox(height: KdsSpacing.xxl),

              // Actions
              Column(
                children: [
                  AuroraButton(
                    label: l10n.learnPracticeAgain,
                    onPressed: () async {
                      final repository = ref.read(RepositoryProviders.learnRepository);
                      await repository.resetProgress(lessonId);

                      // Refresh providers
                      ref.invalidate(continueLearningProvider);
                      ref.invalidate(lessonProgressProvider(lessonId));
                      ref.invalidate(learningSummaryProvider);

                      if (context.mounted) {
                        context.pushReplacementNamed(
                          'lesson_viewer',
                          pathParameters: {'lessonId': lessonId},
                        );
                      }
                    },
                    gradient: true,
                    fullWidth: true,
                  ),
                  
                  const SizedBox(height: KdsSpacing.md),

                  AuroraOutlinedButton(
                    label: l10n.learnBackToLessons,
                    onPressed: () => context.pop(),
                    fullWidth: true,
                  ),
                ],
              ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.1),
            ],
          ),
        ),
      ),
    );
  }
}
