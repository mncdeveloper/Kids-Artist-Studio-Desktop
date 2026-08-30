import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../../../app/navigation/navigation_controller.dart';
import '../../../../core/services/export_service.dart';
import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../../drawing/application/state/drawing_state.dart';
import '../../../drawing/presentation/controllers/drawing_controller.dart';
import '../../application/state/gallery_state.dart';
import '../../domain/entities/gallery_item.dart';
import '../controllers/gallery_controller.dart';
import '../widgets/gallery_grid.dart';

/// Gallery Portfolio Screen (Feature-04).
///
/// Premium portfolio style redesign (UX-1D).
class GalleryPage extends ConsumerWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(galleryControllerProvider);

    final l10n = AppLocalizations.of(context)!;

    return AuroraScaffold(
      bottomPadding: 80,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: KdsSpacing.md),
                child: Row(
                  children: [
                    Text(
                      l10n.galleryTitle,
                      style: KdsTypography.headline.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const Spacer(),
                    if (state.items.isNotEmpty)
                      AuroraBadge(
                        label: l10n.galleryArtworkCount(state.items.length),
                        variant: AuroraBadgeVariant.info,
                      ),
                  ],
                ),
              ),
              Expanded(
                child: _buildGalleryContent(context, ref, state, state.items, l10n),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGalleryContent(
    BuildContext context, 
    WidgetRef ref, 
    GalleryState state, 
    List<GalleryItem> items, 
    AppLocalizations l10n,
  ) {
    return switch (state) {
      GalleryState(isLoading: true) when items.isEmpty =>
        AppLoadingView(label: l10n.galleryLoading),
      GalleryState(hasError: true) when items.isEmpty =>
        AppErrorView(
          title: l10n.galleryErrorTitle,
          message: state.error?.message,
          onRetry: () => ref.read(galleryControllerProvider.notifier).refresh(),
        ),
      _ when items.isEmpty =>
        _EmptyGalleryState(
          l10n: l10n,
          onAction: () => ref.read(navigationControllerProvider.notifier).changeTab(AppTab.draw.index),
        ),
      _ => RefreshIndicator(
          onRefresh: () => ref.read(galleryControllerProvider.notifier).refresh(),
          child: GalleryGrid(
            items: items,
            onItemTap: (item) => _openArtwork(context, ref, item),
            onItemDelete: (item) => _confirmDelete(context, ref, item, l10n),
            onItemSave: (item) => _handleExport(context, ref, item, isShare: false, l10n: l10n),
            onItemShare: (item) => _handleExport(context, ref, item, isShare: true, l10n: l10n),
          ),
        ),
    };
  }

  void _openArtwork(BuildContext context, WidgetRef ref, GalleryItem item) {
    ref.read(galleryControllerProvider.notifier).trackArtworkOpened(item.artworkId);
    
    if (item.artworkId.startsWith('coloring_art_')) {
      final pageId = item.artworkId.replaceFirst('coloring_art_', '');
      context.pushNamed('coloring_workspace', pathParameters: {'id': pageId});
      return;
    }

    ref.read(navigationControllerProvider.notifier).changeTab(AppTab.draw.index);
    ref.read(drawingControllerProvider.notifier).loadDrawing(item.artworkId, DrawingNavigationOrigin.gallery);
  }

  Future<void> _handleExport(
    BuildContext context, 
    WidgetRef ref, 
    GalleryItem item, {
    required bool isShare,
    required AppLocalizations l10n,
  }) async {
    final exportService = ref.read(exportServiceProvider);
    
    // Get bytes from the saved thumbnail (Requirement 1/2)
    Uint8List? bytes;
    if (item.thumbnailPath.startsWith('data:image/png;base64,')) {
      try {
        final base64String = item.thumbnailPath.split(',')[1];
        bytes = base64Decode(base64String);
      } catch (_) {}
    } else {
      // If it's an asset path, load it
      try {
        final data = await DefaultAssetBundle.of(context).load(item.thumbnailPath);
        bytes = data.buffer.asUint8List();
      } catch (_) {}
    }

    if (bytes == null) {
       if (context.mounted) {
         AuroraSnackBar.show(
           context,
           message: l10n.exportError,
           variant: AuroraSnackBarVariant.error,
         );
       }
       return;
    }

    final filename = exportService.generateFilename();
    
    if (isShare) {
      await exportService.shareImage(bytes, filename: filename);
    } else {
      try {
        await exportService.saveToGallery(bytes, name: filename);
        if (context.mounted) {
          AuroraSnackBar.show(
            context,
            message: l10n.exportSuccess,
            variant: AuroraSnackBarVariant.success,
          );
        }
      } catch (_) {
        if (context.mounted) {
          AuroraSnackBar.show(
            context,
            message: l10n.exportError,
            variant: AuroraSnackBarVariant.error,
          );
        }
      }
    }
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, GalleryItem item, AppLocalizations l10n) async {
    await AuroraDialog.show(
      context,
      title: l10n.galleryDeleteConfirmTitle,
      message: l10n.galleryDeleteConfirmMessage,
      confirmLabel: l10n.galleryDeleteConfirmAction,
      cancelLabel: l10n.commonCancel,
      onConfirm: () {
        Navigator.of(context).pop();
        ref.read(galleryControllerProvider.notifier).deleteArtwork(item.artworkId);
      },
    );
  }
}

class _EmptyGalleryState extends StatelessWidget {
  const _EmptyGalleryState({required this.l10n, required this.onAction});

  final AppLocalizations l10n;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AuroraGlassSurface(
        padding: const EdgeInsets.all(KdsSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 160,
              width: 160,
              child: RepaintBoundary(
                child: Lottie.asset(
                  'assets/lottiefiles/child_drawing.json',
                  repeat: true,
                  animate: true,
                ),
              ),
            ),
            const SizedBox(height: KdsSpacing.lg),
            Text(l10n.galleryEmptyTitle, style: KdsTypography.title),
            const SizedBox(height: KdsSpacing.xs),
            Text(
              l10n.galleryEmptySubtitle,
              textAlign: TextAlign.center,
              style: KdsTypography.body.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: KdsSpacing.xl),
            AuroraButton(
              label: l10n.navDraw,
              onPressed: onAction,
              gradient: true,
            ),
          ],
        ),
      ),
    );
  }
}

