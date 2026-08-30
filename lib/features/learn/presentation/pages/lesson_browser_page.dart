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

/// Page displaying all lessons in a specific category (Feature-08A-3).
class LessonBrowserPage extends ConsumerStatefulWidget {
  const LessonBrowserPage({
    required this.categoryId,
    super.key,
  });

  final String categoryId;

  @override
  ConsumerState<LessonBrowserPage> createState() => _LessonBrowserPageState();
}

class _LessonBrowserPageState extends ConsumerState<LessonBrowserPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(learnControllerProvider.notifier).loadLessons(widget.categoryId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(learnControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    
    final category = state.categories.firstWhere(
      (c) => c.id == widget.categoryId,
      orElse: () => LessonCategory(id: widget.categoryId, title: l10n.navLearn),
    );

    return AuroraScaffold(
      body: Column(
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
                const SizedBox(width: KdsSpacing.sm),
                Text(l10n.categoryName(category.id), style: KdsTypography.title),
              ],
            ),
          ),
          
          const SizedBox(height: KdsSpacing.md),

          // Lesson List
          Expanded(
            child: state.isLoading
                ? AppLoadingView(label: l10n.learnLoadingLessons)
                : state.hasError
                    ? AppErrorView(
                        title: l10n.learnErrorLoad,
                        message: state.error?.message,
                        onRetry: () => ref.read(learnControllerProvider.notifier).loadLessons(widget.categoryId),
                      )
                    : _buildLessonGrid(context, state.lessons, l10n),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonGrid(BuildContext context, List<Lesson> lessons, AppLocalizations l10n) {
    if (lessons.isEmpty) {
      return const _EmptyLessonsState();
    }

    return GridView.builder(
      padding: const EdgeInsets.only(bottom: KdsSpacing.xxl),
      itemCount: lessons.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 280,
        mainAxisSpacing: KdsSpacing.md,
        crossAxisSpacing: KdsSpacing.md,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        final lesson = lessons[index];
        return _LessonCard(
          lesson: lesson,
          onTap: () => context.pushNamed(
            'lesson_details',
            pathParameters: {'lessonId': lesson.id},
          ),
        );
      },
    );
  }
}

class _LessonCard extends ConsumerWidget {
  const _LessonCard({required this.lesson, required this.onTap});

  final Lesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final progressAsync = ref.watch(lessonProgressProvider(lesson.id));

    return GestureDetector(
      onTap: onTap,
      child: AuroraGlassSurface(
        padding: const EdgeInsets.all(KdsSpacing.xs),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(KdsSpacing.xs),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (lesson.thumbnailAsset != null)
                          Image.asset(lesson.thumbnailAsset!, fit: BoxFit.contain)
                        else
                          Center(
                            child: Icon(
                              Icons.brush_outlined,
                              size: 40,
                              color: colorScheme.primary.withValues(alpha: 0.2),
                            ),
                          ),
                        
                        // Progress Overlay (Subtle)
                        progressAsync.when(
                          data: (progress) {
                            if (progress.completed) {
                              return Positioned(
                                top: 4,
                                right: 4,
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: Colors.greenAccent,
                                    shape: BoxShape.circle,
                                    boxShadow: KdsShadows.subtle,
                                  ),
                                  child: const Icon(Icons.check, size: 12, color: Colors.white),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                          loading: () => const SizedBox.shrink(),
                          error: (_, __) => const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(KdsSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.lessonTitle(lesson.id),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: KdsTypography.label.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: 2),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            progressAsync.when(
                              data: (progress) {
                                switch (progress.status) {
                                  case LessonStatus.completed:
                                    return Text(
                                      l10n.learnStatusCompleted,
                                      style: KdsTypography.caption.copyWith(
                                        fontSize: 10,
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  case LessonStatus.inProgress:
                                    return Text(
                                      l10n.learnProgressStep(progress.lastStepIndex + 1, lesson.steps.length),
                                      style: KdsTypography.caption.copyWith(
                                        fontSize: 10,
                                        color: colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  case LessonStatus.notStarted:
                                    return Text(
                                      l10n.learnStartLesson,
                                      style: KdsTypography.caption.copyWith(
                                        fontSize: 10,
                                        color: colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                }
                              },
                              loading: () => const SizedBox(
                                  width: 10,
                                  height: 10,
                                  child: CircularProgressIndicator(strokeWidth: 1)),
                              error: (_, __) => const SizedBox.shrink(),
                            ),
                            const Spacer(),
                            Text(
                              l10n.learnStepCount(lesson.steps.length),
                              style: KdsTypography.caption.copyWith(
                                  fontSize: 10,
                                  color: colorScheme.onSurface.withValues(alpha: 0.5)),
                            ),
                          ],
                        ),
                        // Progress Bar for In-Progress Lessons (Phase 8C-4)
                        progressAsync.when(
                          data: (progress) {
                            if (progress.status == LessonStatus.inProgress) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(2),
                                  child: LinearProgressIndicator(
                                    value: (progress.lastStepIndex + 1) / lesson.steps.length,
                                    minHeight: 4,
                                    backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                                    valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                                  ),
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                          loading: () => const SizedBox.shrink(),
                          error: (_, __) => const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyLessonsState extends StatelessWidget {
  const _EmptyLessonsState();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_awesome_mosaic_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          ),
          const SizedBox(height: KdsSpacing.md),
          Text(l10n.coloringComingSoon, style: KdsTypography.title),
          const SizedBox(height: KdsSpacing.xs),
          Text(
            l10n.coloringEmptyCategory,
            style: KdsTypography.bodySmall.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5)),
          ),
        ],
      ),
    );
  }
}
