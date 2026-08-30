import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../domain/entities/coloring_page_library.dart';
import '../widgets/coloring_page_preview.dart';

/// Coloring Page Preview / Intro Screen (Feature-07D-2).
/// 
/// Shows a large preview of the selected artwork and a CTA to start coloring.
class ColoringPreviewPage extends StatelessWidget {
  const ColoringPreviewPage({
    required this.pageId,
    super.key,
  });

  final String pageId;

  @override
  Widget build(BuildContext context) {
    final page = ColoringPageLibrary.findById(pageId);
    
    if (page == null) {
      return const AuroraScaffold(
        body: Center(child: Text('Coloring page not found')),
      );
    }

    return AuroraScaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.sm),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      onPressed: () => context.pop(),
                    ),
                    const Spacer(),
                    Text('Preview', style: KdsTypography.title),
                    const Spacer(),
                    const SizedBox(width: 48), // Balance for back button
                  ],
                ),
              ),
    
              const SizedBox(height: KdsSpacing.lg),
    
              // Large Artwork Preview
              ResponsiveImageContainer(
                aspectRatio: 1,
                maxWidth: 600,
                padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.xl),
                child: GestureDetector(
                  onTap: () => context.pushNamed(
                    'coloring_workspace',
                    pathParameters: {'id': page.id},
                  ),
                  child: AuroraGlassSurface(
                    padding: const EdgeInsets.all(KdsSpacing.md),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: ColoringPagePreview(
                        definition: page,
                        strokeWidth: 2.5,
                      ),
                    ),
                  ),
                ),
              ),
    
              const SizedBox(height: KdsSpacing.xl),
    
              // Text Info
              Text(
                page.displayName,
                style: KdsTypography.display.copyWith(fontSize: 32),
              ),
              const SizedBox(height: KdsSpacing.xs),
              Text(
                'Ready to color?',
                style: KdsTypography.body.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
    
              const SizedBox(height: KdsSpacing.xl),
    
              // CTA Button
              Padding(
                padding: const EdgeInsets.all(KdsSpacing.xl),
                child: AuroraButton(
                  label: 'Start Coloring',
                  onPressed: () => context.pushNamed(
                    'coloring_workspace',
                    pathParameters: {'id': page.id},
                  ),
                  gradient: true,
                  size: AuroraButtonSize.large,
                ),
              ),
              
              const SizedBox(height: KdsSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
