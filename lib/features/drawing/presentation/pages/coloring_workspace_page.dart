import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../../../core/services/export_service.dart';
import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../application/state/coloring_state.dart';
import '../controllers/coloring_controller.dart';
import '../widgets/coloring_canvas.dart';
import '../widgets/raster_coloring_canvas.dart';

/// Interactive Coloring Workspace (Feature-07D-3).
class ColoringWorkspacePage extends ConsumerStatefulWidget {
  const ColoringWorkspacePage({
    required this.pageId,
    super.key,
  });

  final String pageId;

  @override
  ConsumerState<ColoringWorkspacePage> createState() => _ColoringWorkspacePageState();
}

class _ColoringWorkspacePageState extends ConsumerState<ColoringWorkspacePage> {
  final GlobalKey _canvasKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    // Only watch isLoading and definition to avoid frequent rebuilds of the whole page
    final isLoading = ref.watch(coloringControllerProvider(widget.pageId).select((s) => s.isLoading));
    final hasDefinition = ref.watch(coloringControllerProvider(widget.pageId).select((s) => s.definition != null));
    final l10n = AppLocalizations.of(context)!;

    if (isLoading) {
      return AuroraScaffold(body: AppLoadingView(label: l10n.commonStart));
    }

    if (!hasDefinition) {
      return AuroraScaffold(body: Center(child: Text(l10n.coloringErrorLoad)));
    }

    return AuroraScaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top Workspace Bar - only watches its own needs
            _TopBar(pageId: widget.pageId, canvasKey: _canvasKey),

            // Main Canvas Area
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(KdsSpacing.md),
                  child: _CanvasSwitcher(pageId: widget.pageId, canvasKey: _canvasKey),
                ),
              ),
            ),

            // Bottom Controls Area
            _BottomControls(pageId: widget.pageId),
          ],
        ),
      ),
    );
  }
}

class _CanvasSwitcher extends ConsumerWidget {
  const _CanvasSwitcher({required this.pageId, required this.canvasKey});
  final String pageId;
  final GlobalKey canvasKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final definition = ref.watch(coloringControllerProvider(pageId).select((s) => s.definition!));
    final pageState = ref.watch(coloringControllerProvider(pageId).select((s) => s.pageState));
    final controller = ref.read(coloringControllerProvider(pageId).notifier);

    return RepaintBoundary(
      key: canvasKey,
      child: definition.rasterPath != null
          ? RasterColoringCanvas(
              definition: definition,
              pageState: pageState,
              onRegionTapped: controller.fillRegion,
            )
          : ColoringCanvas(
              definition: definition,
              pageState: pageState,
              onRegionTapped: controller.fillRegion,
            ),
    );
  }
}

class _TopBar extends ConsumerWidget {
  const _TopBar({required this.pageId, required this.canvasKey});
  final String pageId;
  final GlobalKey canvasKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = ref.watch(coloringControllerProvider(pageId).select((s) => s.definition?.displayName ?? ''));
    final isSaving = ref.watch(coloringControllerProvider(pageId).select((s) => s.isSaving));
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.sm),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () => context.pop(),
            tooltip: l10n.coloringExit,
          ),
          const SizedBox(width: KdsSpacing.sm),
          Expanded(
            child: Text(
              title, 
              style: KdsTypography.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(width: KdsSpacing.sm),
          if (isSaving)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            const Icon(Icons.check_circle_outline_rounded, color: Colors.greenAccent, size: 20),
        ],
      ),
    );
  }
}

class _BottomControls extends ConsumerWidget {
  const _BottomControls({required this.pageId});
  final String pageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedColor = ref.watch(coloringControllerProvider(pageId).select((s) => s.selectedColor));
    final customColor = ref.watch(coloringControllerProvider(pageId).select((s) => s.customColor));
    final canUndo = ref.watch(coloringControllerProvider(pageId).select((s) => s.undoStack.length > 1));
    final canRedo = ref.watch(coloringControllerProvider(pageId).select((s) => s.redoStack.isNotEmpty));
    final hasColors = ref.watch(coloringControllerProvider(pageId).select((s) => s.pageState?.regionColors.isNotEmpty == true));
    
    final controller = ref.read(coloringControllerProvider(pageId).notifier);
    final l10n = AppLocalizations.of(context)!;

    return AuroraGlassSurface(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      padding: const EdgeInsets.fromLTRB(KdsSpacing.md, KdsSpacing.md, KdsSpacing.md, KdsSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Color Palette
          _ColorPalette(
            selectedColor: selectedColor,
            customColor: customColor,
            onColorSelected: controller.setSelectedColor,
            onCustomTap: () => _showColorPicker(context, customColor, controller.setCustomColor, l10n),
          ),
          
          const SizedBox(height: KdsSpacing.lg),

          // Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ActionButton(
                icon: Icons.undo_rounded,
                label: l10n.drawActionUndo,
                onPressed: canUndo ? controller.undo : null,
              ),
              _ActionButton(
                icon: Icons.refresh_rounded,
                label: l10n.coloringReset,
                onPressed: hasColors ? controller.reset : null,
              ),
              _ActionButton(
                icon: Icons.redo_rounded,
                label: l10n.drawActionRedo,
                onPressed: canRedo ? controller.redo : null,
              ),
              _ActionButton(
                icon: Icons.save_rounded,
                label: l10n.commonSave,
                onPressed: controller.save,
                color: Colors.greenAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showColorPicker(BuildContext context, int currentColor, ValueChanged<int> onSelected, AppLocalizations l10n) {
    Color pickedColor = Color(currentColor);

    AuroraDialog.show(
      context,
      title: l10n.coloringChooseColor,
      content: SizedBox(
        width: 300,
        child: SingleChildScrollView(
          child: BlockPicker(
            pickerColor: pickedColor,
            onColorChanged: (color) => pickedColor = color,
          ),
        ),
      ),
      confirmLabel: l10n.commonApply,
      onConfirm: () {
        onSelected(pickedColor.toARGB32());
        Navigator.of(context).pop();
      },
      cancelLabel: l10n.commonCancel,
    );
  }
}

class _ColorPalette extends StatelessWidget {
  const _ColorPalette({
    required this.selectedColor,
    required this.customColor,
    required this.onColorSelected,
    required this.onCustomTap,
  });

  final int selectedColor;
  final int customColor;
  final ValueChanged<int> onColorSelected;
  final VoidCallback onCustomTap;

  static const List<int> _colors = [
    0xFF000000, // Black
    0xFFFFFFFF, // White
    0xFF9E9E9E, // Gray
    0xFF795548, // Brown
    0xFFFF5252, // Red
    0xFFFF4081, // Pink
    0xFFFFAB40, // Orange
    0xFFFFD740, // Yellow
    0xFF69F0AE, // Green
    0xFF40C4FF, // Blue
    0xFF7C4DFF, // Purple
    0xFFE040FB, // Magenta
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.md),
      child: Row(
        children: [
          ..._colors.map((colorValue) => _buildSwatch(context, colorValue)),
          _buildCustomSwatch(context),
        ],
      ),
    );
  }

  Widget _buildSwatch(BuildContext context, int colorValue) {
    final isSelected = selectedColor == colorValue;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () => onColorSelected(colorValue),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 150),
        scale: isSelected ? 1.2 : 1.0,
        child: Container(
          width: 44,
          height: 44,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: Color(colorValue),
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? colorScheme.primary : Colors.white.withValues(alpha: 0.5),
              width: isSelected ? 3 : 2,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.3),
                blurRadius: 8,
                spreadRadius: 2,
              )
            ] : null,
          ),
        ),
      ),
    );
  }

  Widget _buildCustomSwatch(BuildContext context) {
    final isSelected = selectedColor == customColor;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onCustomTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 150),
        scale: isSelected ? 1.2 : 1.0,
        child: Container(
          width: 44,
          height: 44,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: Color(customColor),
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? colorScheme.primary : Colors.white.withValues(alpha: 0.5),
              width: isSelected ? 3 : 2,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.3),
                blurRadius: 8,
                spreadRadius: 2,
              )
            ] : null,
          ),
          child: const Center(
            child: Icon(Icons.add_rounded, color: Colors.white, size: 24),
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    this.onPressed,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool isEnabled = onPressed != null;
    final displayColor = isEnabled 
        ? (color ?? colorScheme.onSurface) 
        : colorScheme.onSurface.withValues(alpha: 0.3);

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm, vertical: KdsSpacing.xs),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: displayColor, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: KdsTypography.caption.copyWith(
                color: displayColor,
                fontWeight: isEnabled ? FontWeight.bold : FontWeight.normal,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
