import 'package:equatable/equatable.dart';

/// A listable row of an artwork in the Gallery (ETS-10 contract).
///
/// Owned by the Gallery feature: lightweight metadata only — no stroke
/// payload (that lives in the Drawing feature's [CanvasDrawing]). The
/// Gallery lists/orders by [updatedAt] and renders [thumbnailPath]; the
/// Drawing workspace loads the actual canvas by [artworkId].
class GalleryItem extends Equatable {
  const GalleryItem({
    required this.artworkId,
    required this.title,
    required this.thumbnailPath,
    required this.updatedAt,
    this.isDraft = false,
  });

  /// UUID shared with the Drawing feature's `CanvasDrawing.artworkId`.
  final String artworkId;

  /// User-facing title of the artwork.
  final String title;

  /// Path to the thumbnail image (asset or generated file, resolved by a
  /// future media service — ETS-10 stores the reference only).
  final String thumbnailPath;

  /// Last modified time — the Gallery sorts by this (descending).
  final DateTime updatedAt;

  /// Whether this item is an in-progress draft (Issue-3).
  final bool isDraft;

  @override
  List<Object?> get props => [artworkId, title, thumbnailPath, updatedAt, isDraft];
}
