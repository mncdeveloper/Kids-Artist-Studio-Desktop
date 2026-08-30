import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';
import '../localization/learn_localization_x.dart';
import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../domain/entities/lesson.dart';
import '../controllers/learn_controller.dart';

/// Learn tab landing page (Feature-08A).
class LearnPage extends ConsumerWidget {
  const LearnPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(learnControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    return AuroraScaffold(
      bottomPadding: 80,
      body: state.isLoading
          ? AppLoadingView(label: l10n.learnLoading)
          : state.hasError
              ? AppErrorView(
                  title: l10n.settingsErrorTitle, // Using settings error title as it's generic enough
                  message: state.error?.message,
                  onRetry: () => ref.read(learnControllerProvider.notifier).loadCategories(),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: _buildContent(context, ref, state.categories, l10n),
                  ),
                ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, List<LessonCategory> categories, AppLocalizations l10n) {
    final continueLearningAsync = ref.watch(continueLearningProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Hero Card
          AuroraHeroCard(
            title: l10n.learnHeroTitle,
            subtitle: l10n.learnHeroSubtitle,
            gradient: KdsGradients.auroraOcean,
            trailing: const Icon(
              Icons.auto_stories_outlined,
              size: 64,
              color: Colors.white70,
            ),
          ),
          
          continueLearningAsync.when(
            data: (data) => data != null 
                ? _ContinueLearningSection(data: data, l10n: l10n) 
                : const SizedBox(height: KdsSpacing.xl),
            loading: () => const SizedBox(height: KdsSpacing.xl),
            error: (_, __) => const SizedBox(height: KdsSpacing.xl),
          ),

          // Learning Summary (Phase 8C-5)
          _YourLearningSection(l10n: l10n),
          
          const SizedBox(height: KdsSpacing.xl),

          // Roadmap Section
          Text(l10n.learnSectionCategories, style: KdsTypography.title),
          const SizedBox(height: KdsSpacing.md),
          
          // Category Grid
          if (categories.isEmpty)
            Center(child: Text(l10n.learnEmptyCategories))
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                mainAxisSpacing: KdsSpacing.md,
                crossAxisSpacing: KdsSpacing.md,
                childAspectRatio: 1.1,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return _CategoryCard(
                  category: category,
                  onTap: () => context.pushNamed(
                    'learn_browser',
                    pathParameters: {'categoryId': category.id},
                  ),
                );
              },
            ),

          const SizedBox(height: KdsSpacing.xxl),

          // Bottom Status
          Center(
            child: AuroraBadge(
              label: l10n.coloringComingSoon, // Reusing Coming Soon key
              variant: AuroraBadgeVariant.info,
            ),
          ),
          const SizedBox(height: KdsSpacing.xl),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final LessonCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: onTap,
      child: AuroraGlassSurface(
        padding: const EdgeInsets.all(KdsSpacing.md),
        showBlur: false, // Performance: Disable blur in grid items
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Transform.scale(
                scale: category.id == 'vehicles' ? 1.6 : 1.1,
                child: RepaintBoundary(
                  child: Lottie.asset(
                    _getCategoryLottie(category.id),
                    fit: BoxFit.contain,
                    repeat: true,
                    animate: true,
                  ),
                ),
              ),
            ),
            const SizedBox(height: KdsSpacing.sm),
            Text(
              l10n.categoryName(category.id),
              style: KdsTypography.label,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryLottie(String id) {
    switch (id) {
      case 'animals': return 'assets/lottiefiles/animals.json';
      case 'nature': return 'assets/lottiefiles/nature.json';
      case 'vehicles': return 'assets/lottiefiles/vehicles.json';
      default: return 'assets/lottiefiles/learn.json';
    }
  }
}

class _ContinueLearningSection extends StatelessWidget {
  const _ContinueLearningSection({required this.data, required this.l10n});

  final ContinueLearningData data;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: KdsSpacing.xl),
        Text(l10n.learnSectionContinue, style: KdsTypography.title),
        const SizedBox(height: KdsSpacing.md),
        _ContinueLearningCard(data: data, l10n: l10n),
        const SizedBox(height: KdsSpacing.xxl),
      ],
    );
  }
}

class _ContinueLearningCard extends StatelessWidget {
  const _ContinueLearningCard({required this.data, required this.l10n});

  final ContinueLearningData data;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final lesson = data.lesson;
    final progress = data.progress;

    return AuroraGlassSurface(
      padding: const EdgeInsets.all(KdsSpacing.md),
      child: Row(
        children: [
          // Artwork
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: KdsShadows.subtle,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: lesson.thumbnailAsset != null
                  ? Image.asset(lesson.thumbnailAsset!, fit: BoxFit.contain)
                  : const Icon(Icons.brush_outlined, size: 40, color: Colors.grey),
            ),
          ),
          
          const SizedBox(width: KdsSpacing.md),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.lessonTitle(lesson.id),
                  style: KdsTypography.label.copyWith(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.learnProgressStep(progress.lastStepIndex + 1, lesson.steps.length),
                  style: KdsTypography.bodySmall.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: KdsSpacing.sm),
                AuroraButton(
                  label: l10n.commonContinue,
                  size: AuroraButtonSize.small,
                  onPressed: () => context.pushNamed(
                    'lesson_viewer',
                    pathParameters: {'lessonId': lesson.id},
                  ),
                  gradient: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _YourLearningSection extends ConsumerWidget {
  const _YourLearningSection({required this.l10n});
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(learningSummaryProvider);

    return summaryAsync.when(
      data: (data) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.learnSectionYourLearning, style: KdsTypography.title),
          const SizedBox(height: KdsSpacing.md),
          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  label: l10n.learnStatusCompleted,
                  value: data.completedCount.toString(),
                  icon: Icons.check_circle_outline_rounded,
                  color: Colors.greenAccent,
                ),
              ),
              const SizedBox(width: KdsSpacing.md),
              Expanded(
                child: _SummaryCard(
                  label: l10n.learnStatusInProgress,
                  value: data.inProgressCount.toString(),
                  icon: Icons.auto_awesome_mosaic_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        ],
      ),
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AuroraGlassSurface(
      padding: const EdgeInsets.all(KdsSpacing.md),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 8),
              Text(
                value,
                style: KdsTypography.display.copyWith(fontSize: 24, color: color),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: KdsTypography.caption.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

