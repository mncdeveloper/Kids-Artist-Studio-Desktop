import 'package:flutter/material.dart';

import '../../../../kds/kds.dart';
import '../../domain/entities/gallery_item.dart';
import 'gallery_card.dart';

/// Responsive grid for displaying artworks (Feature-04).
class GalleryGrid extends StatelessWidget {
  const GalleryGrid({
    required this.items,
    required this.onItemTap,
    required this.onItemDelete,
    required this.onItemSave,
    required this.onItemShare,
    super.key,
  });

  final List<GalleryItem> items;
  final ValueChanged<GalleryItem> onItemTap;
  final ValueChanged<GalleryItem> onItemDelete;
  final ValueChanged<GalleryItem> onItemSave;
  final ValueChanged<GalleryItem> onItemShare;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(bottom: KdsSpacing.xxl),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: KdsSpacing.md,
        crossAxisSpacing: KdsSpacing.md,
        childAspectRatio: 0.85,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GalleryCard(
          item: item,
          index: index,
          onEdit: () => onItemTap(item),
          onSaveImage: () => onItemSave(item),
          onShare: () => onItemShare(item),
          onDelete: () => onItemDelete(item),
        );
      },
    );
  }
}
