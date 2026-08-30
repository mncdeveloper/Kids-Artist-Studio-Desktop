import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../kds/kds.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';
import '../../domain/entities/coloring_page.dart';
import '../../domain/entities/coloring_page_library.dart';
import '../widgets/coloring_page_preview.dart';

/// Coloring Gallery Screen (Feature-07D-2).
/// 
/// Allows children to browse and select coloring pages by category.
class ColoringGalleryPage extends StatefulWidget {
  const ColoringGalleryPage({super.key});

  @override
  State<ColoringGalleryPage> createState() => _ColoringGalleryPageState();
}

class _ColoringGalleryPageState extends State<ColoringGalleryPage> {
  ColoringCategory? _selectedCategory; // null means 'All'

  @override
  Widget build(BuildContext context) {
    final allPages = ColoringPageLibrary.all;
    final filteredPages = _selectedCategory == null 
        ? allPages 
        : allPages.where((p) => p.category == _selectedCategory).toList();
    final l10n = AppLocalizations.of(context)!;

    return AuroraScaffold(
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(KdsSpacing.md, KdsSpacing.xl, KdsSpacing.md, KdsSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                        onPressed: () => context.pop(),
                      ),
                      const SizedBox(width: KdsSpacing.sm),
                      Text(l10n.navColoring, style: KdsTypography.title),
                    ],
                  ),
                  const SizedBox(height: KdsSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.only(left: 48),
                    child: Text(
                      l10n.coloringHeroBody,
                      style: KdsTypography.body.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Category Selector
          SliverToBoxAdapter(
            child: _CategorySelector(
              l10n: l10n,
              selectedCategory: _selectedCategory,
              onCategorySelected: (category) {
                setState(() {
                  _selectedCategory = category;
                });
              },
            ),
          ),

          const SliverPadding(padding: EdgeInsets.only(bottom: KdsSpacing.lg)),

          // Grid
          if (filteredPages.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _EmptyCategoryState(l10n: l10n),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  mainAxisSpacing: KdsSpacing.md,
                  crossAxisSpacing: KdsSpacing.md,
                  childAspectRatio: 0.85,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final page = filteredPages[index];
                    return _ColoringPageCard(
                      page: page,
                      onTap: () => context.pushNamed(
                        'coloring_preview', 
                        pathParameters: {'id': page.id},
                      ),
                    );
                  },
                  childCount: filteredPages.length,
                ),
              ),
            ),
          
          const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
        ],
      ),
    );
  }
}

class _CategorySelector extends StatelessWidget {
  const _CategorySelector({
    required this.l10n,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final AppLocalizations l10n;
  final ColoringCategory? selectedCategory;
  final ValueChanged<ColoringCategory?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md),
      child: Row(
        children: [
          _buildChip(context, null), // 'All'
          ...ColoringCategory.values.map((cat) => _buildChip(context, cat)),
        ],
      ),
    );
  }

  Widget _buildChip(BuildContext context, ColoringCategory? category) {
    final isSelected = category == selectedCategory;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(right: KdsSpacing.sm),
      child: ChoiceChip(
        label: Text(category == null ? l10n.coloringCategoryAll : _categoryLabel(category)),
        selected: isSelected,
        onSelected: (_) => onCategorySelected(category),
        selectedColor: colorScheme.primary.withValues(alpha: 0.15),
        labelStyle: KdsTypography.label.copyWith(
          color: isSelected ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.7),
          fontSize: 12,
        ),
        showCheckmark: false,
        shape: RoundedRectangleBorder(
          borderRadius: KdsRadius.pillRadius,
          side: BorderSide(
            color: isSelected ? colorScheme.primary : Colors.transparent,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  String _categoryLabel(ColoringCategory category) {
    final name = category.name;
    return name[0].toUpperCase() + name.substring(1);
  }
}

class _ColoringPageCard extends StatelessWidget {
  const _ColoringPageCard({required this.page, required this.onTap});

  final ColoringPageDefinition page;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${page.displayName} coloring page',
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AuroraGlassSurface(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(KdsSpacing.xs),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: ColoringPagePreview(
                          definition: page,
                          isThumbnail: true,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm, vertical: KdsSpacing.sm),
                child: Text(
                  page.displayName,
                  textAlign: TextAlign.center,
                  style: KdsTypography.label.copyWith(fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCategoryState extends StatelessWidget {
  const _EmptyCategoryState({required this.l10n});
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_awesome_mosaic_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
          ),
          const SizedBox(height: KdsSpacing.md),
          Text(
            '✨',
            style: KdsTypography.display.copyWith(fontSize: 32),
          ),
          const SizedBox(height: KdsSpacing.sm),
          Text(
            l10n.coloringComingSoon,
            style: KdsTypography.label,
          ),
          const SizedBox(height: KdsSpacing.xs),
          Text(
            l10n.coloringEmptyCategory,
            style: KdsTypography.body.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
