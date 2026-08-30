import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../../../kds/kds.dart';
import '../../domain/entities/gallery_item.dart';

/// Polaroid-style premium artwork card (UX-1D).
class GalleryCard extends StatefulWidget {
  const GalleryCard({
    required this.item,
    required this.onEdit,
    required this.onDelete,
    required this.onSaveImage,
    required this.onShare,
    this.index = 0,
    super.key,
  });

  final GalleryItem item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onSaveImage;
  final VoidCallback onShare;
  final int index;

  @override
  State<GalleryCard> createState() => _GalleryCardState();
}

class _GalleryCardState extends State<GalleryCard> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );
  late final Animation<double> _scale = Tween<double>(begin: 1.0, end: 1.03).animate(
    CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Widget _buildThumbnail(String path, ColorScheme colorScheme) {
    if (path.startsWith('data:image/png;base64,')) {
      try {
        final base64String = path.split(',')[1];
        final bytes = base64Decode(base64String);
        return Image.memory(
          bytes,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => _buildPlaceholder(colorScheme),
        );
      } catch (e) {
        return _buildPlaceholder(colorScheme);
      }
    }
    
    return Image.asset(
      path,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => _buildPlaceholder(colorScheme),
    );
  }

  Widget _buildPlaceholder(ColorScheme colorScheme) {
    return Center(
      child: Icon(
        Icons.image_outlined,
        color: colorScheme.primary.withValues(alpha: 0.1),
        size: 64,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final dateStr = DateFormat.yMMMd().format(widget.item.updatedAt);
    
    // Slight rotation variation (+/- 1 degree) based on index
    final rotation = (widget.index % 2 == 0 ? 1.0 : -1.0) * (math.pi / 180);

    return MouseRegion(
      onEnter: (_) => _ctrl.forward(),
      onExit: (_) => _ctrl.reverse(),
      child: GestureDetector(
        onTapDown: (_) => _ctrl.forward(),
        onTapUp: (_) {
          _ctrl.reverse();
          widget.onEdit();
        },
        onTapCancel: () => _ctrl.reverse(),
        child: ScaleTransition(
          scale: _scale,
          child: Transform.rotate(
            angle: rotation,
            child: AuroraGlassSurface(
              padding: const EdgeInsets.all(KdsSpacing.sm),
              borderRadius: BorderRadius.circular(12),
              shadows: KdsShadows.standard,
              child: Container(
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Large Thumbnail Area
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(KdsSpacing.xs),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: widget.item.thumbnailPath.isNotEmpty
                              ? _buildThumbnail(widget.item.thumbnailPath, colorScheme)
                              : _buildPlaceholder(colorScheme),
                        ),
                      ),
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.fromLTRB(KdsSpacing.sm, 2, 4, KdsSpacing.sm),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.item.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: KdsTypography.label.copyWith(
                                    fontSize: 13,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                                Text(
                                  dateStr,
                                  style: KdsTypography.caption.copyWith(
                                    color: colorScheme.onSurface.withValues(alpha: 0.5),
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            icon: Icon(
                              Icons.more_vert_rounded, 
                              size: 20, 
                              color: colorScheme.onSurface.withValues(alpha: 0.6)
                            ),
                            padding: EdgeInsets.zero,
                            onSelected: (value) {
                              switch (value) {
                                case 'edit': widget.onEdit(); break;
                                case 'save': widget.onSaveImage(); break;
                                case 'share': widget.onShare(); break;
                                case 'delete': widget.onDelete(); break;
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'edit',
                                child: _MenuRow(icon: Icons.edit_outlined, label: l10n.commonEdit),
                              ),
                              PopupMenuItem(
                                value: 'save',
                                child: _MenuRow(icon: Icons.download_rounded, label: l10n.exportSave),
                              ),
                              PopupMenuItem(
                                value: 'share',
                                child: _MenuRow(icon: Icons.share_outlined, label: l10n.exportShare),
                              ),
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                value: 'delete',
                                child: _MenuRow(
                                  icon: Icons.delete_outline_rounded, 
                                  label: l10n.commonDelete, 
                                  color: colorScheme.error
                                ),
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
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});
  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Text(label, style: KdsTypography.bodySmall.copyWith(color: color)),
      ],
    );
  }
}

