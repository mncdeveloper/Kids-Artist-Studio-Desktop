import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../../../app/navigation/navigation_controller.dart';
import '../../../../kds/kds.dart';
import '../../application/state/drawing_state.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../../domain/entities/palette_color.dart';
import '../../domain/entities/background_library.dart';
import '../../domain/entities/stamp_library.dart';
import '../../domain/entities/sticker_library.dart';
import '../controllers/drawing_controller.dart';
import 'unsaved_changes_dialog.dart';

/// Professional Drawing UI (Feature-05 Revision).
///
/// Implements a Fixed Main Toolbar + Dynamic Context Panel architecture.
class DrawingToolbar extends ConsumerWidget {
  const DrawingToolbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(drawingControllerProvider);
    final controller = ref.read(drawingControllerProvider.notifier);

    return Column(
      key: const Key('drawing_toolbar'),
      mainAxisSize: MainAxisSize.min,
      children: [
        // Section A: Fixed Main Toolbar
        _MainToolbar(state: state, controller: controller),
        
        // Expansion Toggle Section (Feature-04B)
        if (_hasOptions(state.selectedTool))
          _ExpandCollapseToggle(state: state, controller: controller),

        // Section B: Dynamic Context Panel
        AnimatedSize(
          duration: KdsDurations.premium,
          curve: Curves.easeInOut,
          child: state.isToolPanelExpanded 
              ? Padding(
                  padding: const EdgeInsets.only(top: KdsSpacing.sm),
                  child: _ContextPanel(state: state, controller: controller),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  bool _hasOptions(DrawingTool tool) {
    return tool == DrawingTool.brush || 
           tool == DrawingTool.eraser || 
           tool == DrawingTool.shapes ||
           tool == DrawingTool.stickers ||
           tool == DrawingTool.background ||
           tool == DrawingTool.fill ||
           tool == DrawingTool.text;
  }
}

class _ExpandCollapseToggle extends StatelessWidget {
  const _ExpandCollapseToggle({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final label = _toolLabel(state.selectedTool, l10n);

    return GestureDetector(
      onTap: controller.toggleToolPanel,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: KdsSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: 2),
        decoration: BoxDecoration(
          color: colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: KdsRadius.pillRadius,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedRotation(
              duration: KdsDurations.fast,
              turns: state.isToolPanelExpanded ? 0.0 : 0.5,
              child: Icon(
                Icons.keyboard_arrow_up,
                size: 14,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              l10n.drawOptions(label),
              style: KdsTypography.caption.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 9,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _toolLabel(DrawingTool tool, AppLocalizations l10n) {
    switch (tool) {
      case DrawingTool.brush: return l10n.drawToolBrush;
      case DrawingTool.eraser: return l10n.drawToolEraser;
      case DrawingTool.shapes: return l10n.drawToolShapes;
      case DrawingTool.stamps: return l10n.drawToolStamps;
      case DrawingTool.stickers: return l10n.drawToolStickers;
      case DrawingTool.background: return l10n.drawActionCanvas;
      case DrawingTool.fill: return l10n.drawToolFill;
      case DrawingTool.text: return l10n.drawToolText;
    }
  }
}

class _MainToolbar extends ConsumerWidget {
  const _MainToolbar({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 360;
        final colorScheme = Theme.of(context).colorScheme;
        
        return AuroraGlassSurface(
          borderRadius: KdsRadius.xlRadius,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section 1: CREATE
              _SectionHeader(
                label: l10n.drawSectionCreate, 
                icon: Icons.auto_awesome_rounded,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 4),
              _buildToolRow(
                isNarrow: isNarrow,
                children: [
                  _ToolbarButton(
                    icon: Icons.brush_outlined,
                    label: l10n.drawToolBrush,
                    isActive: state.selectedTool == DrawingTool.brush,
                    onTap: () => controller.setTool(DrawingTool.brush),
                  ),
                  _ToolbarButton(
                    icon: Icons.auto_fix_normal_outlined,
                    label: l10n.drawToolEraser,
                    isActive: state.selectedTool == DrawingTool.eraser,
                    onTap: () => controller.setTool(DrawingTool.eraser),
                  ),
                  _ToolbarButton(
                    icon: Icons.category_outlined,
                    label: l10n.drawToolShapes,
                    isActive: state.selectedTool == DrawingTool.shapes,
                    onTap: () => controller.setTool(DrawingTool.shapes),
                  ),
                  _ToolbarButton(
                    icon: Icons.auto_awesome_motion_outlined,
                    label: l10n.drawToolStamps,
                    isActive: state.selectedTool == DrawingTool.stamps,
                    onTap: () => controller.setTool(DrawingTool.stamps),
                  ),
                  _ToolbarButton(
                    icon: Icons.auto_awesome_outlined,
                    label: l10n.drawToolStickers,
                    isActive: state.selectedTool == DrawingTool.stickers,
                    onTap: () => controller.setTool(DrawingTool.stickers),
                  ),
                  _ToolbarButton(
                    icon: Icons.format_color_fill_outlined,
                    label: l10n.drawToolFill,
                    isActive: state.selectedTool == DrawingTool.fill,
                    onTap: () => controller.setTool(DrawingTool.fill),
                  ),
                  _ToolbarButton(
                    icon: Icons.text_fields_rounded,
                    label: l10n.drawToolText,
                    isActive: state.selectedTool == DrawingTool.text,
                    onTap: () => controller.setTool(DrawingTool.text),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Section 2: ACTIONS
              _SectionHeader(
                label: l10n.drawSectionActions, 
                icon: Icons.settings_suggest_rounded,
                color: colorScheme.onSurface.withValues(alpha: 0.4),
              ),
              const SizedBox(height: 4),
              _buildToolRow(
                isNarrow: isNarrow,
                children: [
                  _ToolbarButton(
                    icon: Icons.layers_outlined,
                    label: l10n.drawActionCanvas,
                    isActive: state.selectedTool == DrawingTool.background,
                    onTap: () => controller.setTool(DrawingTool.background),
                  ),
                  _ToolbarButton(
                    icon: Icons.undo_outlined,
                    label: l10n.drawActionUndo,
                    isEnabled: state.undoStack.length > 1,
                    onTap: controller.undo,
                  ),
                  _ToolbarButton(
                    icon: Icons.redo_outlined,
                    label: l10n.drawActionRedo,
                    isEnabled: state.redoStack.isNotEmpty,
                    onTap: controller.redo,
                  ),
                  _ToolbarButton(
                    icon: Icons.save_outlined,
                    label: l10n.drawActionSave,
                    iconColor: Colors.greenAccent,
                    onTap: () => _manualSave(context, ref, state, controller, l10n),
                  ),
                  _ToolbarButton(
                    icon: Icons.delete_outline,
                    label: l10n.drawActionDelete,
                    iconColor: Theme.of(context).colorScheme.error,
                    onTap: () => _confirmClear(context, controller, l10n),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildToolRow({required bool isNarrow, required List<Widget> children}) {
    if (isNarrow) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: children.map((c) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: c,
          )).toList(),
        ),
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: children,
    );
  }

  Future<void> _manualSave(BuildContext context, WidgetRef ref, DrawingState state, DrawingController controller, AppLocalizations l10n) async {
    if (state.originalArtworkId != null && state.isDirty) {
      final choice = await showDrawingSaveDialog(
        context: context, 
        isExistingArtwork: true,
      );

      if (choice == DrawingSaveDecision.cancel || choice == null) return;

      switch (choice) {
        case DrawingSaveDecision.update:
          await controller.updateDrawing();
          break;
        case DrawingSaveDecision.saveAsNew:
          await controller.saveAsNew();
          break;
        case DrawingSaveDecision.discard:
          controller.discard();
          // Navigate back after discard
          final originIndex = state.navigationOrigin == DrawingNavigationOrigin.gallery 
              ? AppTab.gallery.index 
              : AppTab.studio.index;
          ref.read(navigationControllerProvider.notifier).changeTab(originIndex);
          break;
        default: break;
      }
    } else if (state.originalArtworkId == null) {
      // New drawing: Direct save if dirty
      if (state.isDirty) {
        await controller.saveAsNew();
      }
    }
  }

  Future<void> _confirmClear(BuildContext context, DrawingController controller, AppLocalizations l10n) async {
    await AuroraDialog.show(
      context,
      title: l10n.drawClearDialogTitle,
      message: l10n.drawClearDialogMessage,
      confirmLabel: l10n.drawClearDialogConfirm,
      cancelLabel: l10n.commonCancel,
      onConfirm: () {
        Navigator.of(context).pop();
        controller.clearCanvas();
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label, required this.icon, required this.color});
  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: KdsTypography.caption.copyWith(
              fontSize: 8,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.0,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
    this.isEnabled = true,
    this.iconColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;
  final bool isEnabled;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isActive 
        ? colorScheme.primary 
        : (isEnabled ? (iconColor ?? colorScheme.onSurface.withValues(alpha: 0.7)) : colorScheme.onSurface.withValues(alpha: 0.3));

    return Tooltip(
      message: label,
      child: InkWell(
        onTap: isEnabled ? onTap : null,
        borderRadius: KdsRadius.mdRadius,
        child: AnimatedScale(
          duration: KdsDurations.premium,
          scale: isActive ? 1.08 : 1.0,
          curve: Curves.elasticOut,
          child: SizedBox(
            width: 48,
            height: 48,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: KdsDurations.premium,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: isActive ? colorScheme.primary.withValues(alpha: 0.1) : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: KdsTypography.caption.copyWith(
                    color: color,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                    fontSize: 9,
                    letterSpacing: 0.1,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContextPanel extends StatelessWidget {
  const _ContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  Widget build(BuildContext context) {
    return _buildPanelContent(context);
  }

  Widget _buildPanelContent(BuildContext context) {
    switch (state.selectedTool) {
      case DrawingTool.brush:
        return _BrushContextPanel(state: state, controller: controller);
      case DrawingTool.eraser:
        return _EraserContextPanel(state: state, controller: controller);
      case DrawingTool.shapes:
        return _ShapesContextPanel(state: state, controller: controller);
      case DrawingTool.stamps:
        return _StampsContextPanel(state: state, controller: controller);
      case DrawingTool.stickers:
        return _StickersContextPanel(state: state, controller: controller);
      case DrawingTool.background:
        return _BackgroundContextPanel(state: state, controller: controller);
      case DrawingTool.fill:
        return _FillContextPanel(state: state, controller: controller);
      case DrawingTool.text:
        return _TextContextPanel(state: state, controller: controller);
    }
  }
}

class _TextContextPanel extends StatefulWidget {
  const _TextContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  State<_TextContextPanel> createState() => _TextContextPanelState();
}

class _TextContextPanelState extends State<_TextContextPanel> {
  late TextEditingController _textController;
  final FocusNode _focusNode = FocusNode();
  final _fonts = ['Nunito', 'Baloo2'];

  @override
  void initState() {
    super.initState();
    _setupController();
    if (widget.state.editingTextId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNode.requestFocus();
      });
    }
  }

  @override
  void didUpdateWidget(_TextContextPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state.selectedElementId != oldWidget.state.selectedElementId) {
      _setupController();
    }
    if (widget.state.editingTextId != null && oldWidget.state.editingTextId == null) {
       _focusNode.requestFocus();
    }
  }

  void _setupController() {
    String text = '';
    if (widget.state.selectedElementId != null) {
      final element = widget.state.canvas?.elements.cast<DrawingElement?>().firstWhere(
            (e) => e?.id == widget.state.selectedElementId,
            orElse: () => null,
          );
      if (element is TextElement) {
        text = element.text;
      }
    }
    _textController = TextEditingController(text: text);
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final isEditing = widget.state.selectedElementId != null &&
        widget.state.canvas?.elements.any((e) => e.id == widget.state.selectedElementId && e is TextElement) == true;

    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.all(KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: AuroraTextField(
                  controller: _textController,
                  focusNode: _focusNode,
                  hint: l10n.drawTextHint,
                  onChanged: (val) {
                    if (isEditing) {
                      widget.controller.updateText(widget.state.selectedElementId!, val);
                    }
                  },
                ),
              ),
              const SizedBox(width: KdsSpacing.sm),
              AuroraFAB(
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  widget.controller.finalizeText();
                },
                icon: Icons.check_rounded,
              ),
            ],
          ),
          const SizedBox(height: KdsSpacing.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // Font Selector
                for (final font in _fonts)
                  Padding(
                    padding: const EdgeInsets.only(right: KdsSpacing.xs),
                    child: AuroraChoiceChip<String>(
                      label: font,
                      value: font,
                      groupValue: widget.state.selectedFontFamily,
                      onSelected: (val) => widget.controller.setTextFontFamily(val),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: KdsSpacing.md),
          Row(
            children: [
              // Bold Toggle
              AuroraChoiceChip<bool>(
                label: l10n.drawTextBold,
                value: true,
                groupValue: widget.state.isBold,
                onSelected: (_) => widget.controller.toggleTextBold(),
              ),
              const Spacer(),
              // Alignment
              _AlignmentButton(
                icon: Icons.format_align_left_rounded,
                align: 'left',
                current: widget.state.selectedTextAlign,
                onSelected: widget.controller.setTextAlign,
              ),
              _AlignmentButton(
                icon: Icons.format_align_center_rounded,
                align: 'center',
                current: widget.state.selectedTextAlign,
                onSelected: widget.controller.setTextAlign,
              ),
              _AlignmentButton(
                icon: Icons.format_align_right_rounded,
                align: 'right',
                current: widget.state.selectedTextAlign,
                onSelected: widget.controller.setTextAlign,
              ),
            ],
          ),
          const SizedBox(height: KdsSpacing.md),
          // Size
          _TextSizeSelector(state: widget.state, controller: widget.controller),
          const SizedBox(height: KdsSpacing.md),
          // Palette
          _PaletteRow(
            colors: DrawingPalette.row1,
            selectedColor: widget.state.selectedColor,
            onColorSelected: widget.controller.setColor,
            customColor: widget.state.customColor,
            onCustomTap: () => _showColorPicker(context, widget.state, widget.controller, l10n),
            l10n: l10n,
          ),
        ],
      ),
    );
  }
}

class _AlignmentButton extends StatelessWidget {
  const _AlignmentButton({
    required this.icon,
    required this.align,
    required this.current,
    required this.onSelected,
  });

  final IconData icon;
  final String align;
  final String current;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final isSelected = align == current;
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton(
      icon: Icon(icon, color: isSelected ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.4)),
      onPressed: () => onSelected(align),
    );
  }
}

class _TextSizeSelector extends StatelessWidget {
  const _TextSizeSelector({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  static const _sizes = [24.0, 42.0, 64.0, 96.0];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final size in _sizes) ...[
            AuroraChoiceChip<double>(
              label: _textSizeLabel(size, l10n),
              value: size,
              groupValue: state.selectedFontSize,
              onSelected: (val) => controller.setTextFontSize(val),
            ),
            if (size != _sizes.last) const SizedBox(width: KdsSpacing.sm),
          ],
        ],
      ),
    );
  }

  String _textSizeLabel(double size, AppLocalizations l10n) {
    if (size <= 24.0) return l10n.drawSizeSmall;
    if (size <= 42.0) return l10n.drawSizeMedium;
    if (size <= 64.0) return l10n.drawSizeLarge;
    return l10n.drawSizeXLarge;
  }
}

class _FillContextPanel extends StatelessWidget {
  const _FillContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.all(KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.drawToolFill, style: KdsTypography.label),
          const SizedBox(height: KdsSpacing.md),
          _PaletteRow(
            colors: DrawingPalette.row1,
            selectedColor: state.selectedColor,
            onColorSelected: controller.setColor,
            customColor: state.customColor,
            onCustomTap: () => _showColorPicker(context, state, controller, l10n),
            l10n: l10n,
          ),
          const SizedBox(height: KdsSpacing.sm),
          _PaletteRow(
            colors: DrawingPalette.row2,
            selectedColor: state.selectedColor,
            onColorSelected: controller.setColor,
            customColor: state.customColor,
            onCustomTap: () => _showColorPicker(context, state, controller, l10n),
            l10n: l10n,
          ),
        ],
      ),
    );
  }
}

class _StampsContextPanel extends StatefulWidget {
  const _StampsContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  State<_StampsContextPanel> createState() => _StampsContextPanelState();
}

class _StampsContextPanelState extends State<_StampsContextPanel> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static final _categories = StampCategory.values.map((c) => c.name[0].toUpperCase() + c.name.substring(1)).toList();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<StampType> _getStampsForCategory(int index) {
    final category = StampCategory.values[index];
    return StampLibrary.getByCategory(category).map((s) => s.type).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.only(bottom: KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: colorScheme.primary,
            unselectedLabelColor: colorScheme.onSurface.withValues(alpha: 0.5),
            indicatorColor: colorScheme.primary,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 3,
            dividerColor: Colors.transparent,
            labelStyle: KdsTypography.label.copyWith(fontSize: 12),
            tabs: [
              for (final cat in _categories)
                Tab(text: cat),
            ],
          ),
          const SizedBox(height: KdsSpacing.sm),
          SizedBox(
            height: 90, // Increased height for cards
            child: TabBarView(
              controller: _tabController,
              children: [
                for (int i = 0; i < _categories.length; i++)
                  _StampGrid(
                    stamps: _getStampsForCategory(i),
                    selectedStamp: widget.state.selectedStamp,
                    onStampSelected: widget.controller.setStamp,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StampGrid extends StatelessWidget {
  const _StampGrid({
    required this.stamps,
    required this.selectedStamp,
    required this.onStampSelected,
  });

  final List<StampType> stamps;
  final StampType selectedStamp;
  final ValueChanged<StampType> onStampSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: stamps.length,
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm),
      separatorBuilder: (_, __) => const SizedBox(width: KdsSpacing.md),
      itemBuilder: (context, index) {
        final type = stamps[index];
        final isSelected = selectedStamp == type;
        final colorScheme = Theme.of(context).colorScheme;

        return GestureDetector(
          onTap: () => onStampSelected(type),
          child: AnimatedScale(
            duration: const Duration(milliseconds: 150),
            scale: isSelected ? 1.1 : 1.0,
            child: Container(
              width: 70,
              decoration: BoxDecoration(
                color: isSelected 
                    ? colorScheme.primary.withValues(alpha: 0.15) 
                    : Colors.white.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? colorScheme.primary : Colors.white.withValues(alpha: 0.2),
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.2),
                    blurRadius: 10,
                  )
                ] : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_stampEmoji(type), style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 4),
                  Text(
                    _stampLabel(type),
                    style: KdsTypography.caption.copyWith(
                      fontSize: 8,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StickersContextPanel extends StatefulWidget {
  const _StickersContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  State<_StickersContextPanel> createState() => _StickersContextPanelState();
}

class _StickersContextPanelState extends State<_StickersContextPanel> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  List<StickerPack> get _allTabs => [
    const StickerPack(id: 'favorites', name: 'Favorites', icon: '⭐', stickers: []),
    const StickerPack(id: 'recents', name: 'Recently Used', icon: '🕒', stickers: []),
    ...StickerLibrary.packs,
  ];

  @override
  void initState() {
    super.initState();
    final initialIndex = _allTabs.indexWhere((p) => p.id == widget.state.selectedStickerPackId).clamp(0, _allTabs.length - 1);
    _tabController = TabController(
      length: _allTabs.length, 
      vsync: this,
      initialIndex: initialIndex,
    );
    _tabController.addListener(_handleTabChange);
  }

  void _handleTabChange() {
    if (!_tabController.indexIsChanging) {
      widget.controller.setStickerPack(_allTabs[_tabController.index].id);
    }
  }

  @override
  void didUpdateWidget(_StickersContextPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state.selectedStickerPackId != oldWidget.state.selectedStickerPackId) {
      final newIndex = _allTabs.indexWhere((p) => p.id == widget.state.selectedStickerPackId).clamp(0, _allTabs.length - 1);
      if (newIndex != _tabController.index) {
        _tabController.animateTo(newIndex);
      }
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.only(bottom: KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: colorScheme.primary,
            unselectedLabelColor: colorScheme.onSurface.withValues(alpha: 0.5),
            indicatorColor: colorScheme.primary,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 3,
            dividerColor: Colors.transparent,
            labelStyle: KdsTypography.label.copyWith(fontSize: 12),
            tabs: [
              for (final pack in _allTabs)
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(pack.name),
                      if (!pack.isUnlocked) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.lock_outline, size: 12),
                      ],
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: KdsSpacing.sm),
          SizedBox(
            height: 100, // Slightly more height for the favorite heart
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final pack in _allTabs)
                  _buildPackGrid(pack),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackGrid(StickerPack pack) {
    if (!pack.isUnlocked) {
      return _LockedStickerState(pack: pack);
    }

    List<StickerDefinition> stickers;
    String emptyTitle;
    String emptySubtitle;

    if (pack.id == 'favorites') {
      stickers = widget.state.favoriteStickerIds
          .map((id) => StickerLibrary.findById(id))
          .whereType<StickerDefinition>()
          .toList();
      emptyTitle = 'No favorites yet';
      emptySubtitle = 'Tap the favorite icon on a sticker to keep it here.';
    } else if (pack.id == 'recents') {
      stickers = widget.state.recentStickerIds
          .map((id) => StickerLibrary.findById(id))
          .whereType<StickerDefinition>()
          .toList();
      emptyTitle = 'Nothing here yet';
      emptySubtitle = 'Stickers you use will appear here.';
    } else {
      stickers = StickerLibrary.byPack(pack.id);
      emptyTitle = 'Empty';
      emptySubtitle = 'No stickers found here.';
    }

    if (stickers.isEmpty) {
      return _EmptyStickerState(title: emptyTitle, subtitle: emptySubtitle);
    }

    return _StickerGrid(
      stickers: stickers,
      selectedStickerId: widget.state.selectedStickerId,
      favoriteStickerIds: widget.state.favoriteStickerIds,
      onStickerSelected: widget.controller.setSticker,
      onToggleFavorite: widget.controller.toggleFavorite,
    );
  }
}

class _LockedStickerState extends StatelessWidget {
  const _LockedStickerState({required this.pack});
  final StickerPack pack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: InkWell(
        onTap: () => _showLockedDialog(context, pack, l10n),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.lg, vertical: KdsSpacing.md),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colorScheme.primary.withValues(alpha: 0.1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock_person_rounded, color: colorScheme.primary, size: 28),
              const SizedBox(height: 4),
              Text(
                pack.name,
                style: KdsTypography.label.copyWith(
                  color: colorScheme.onSurface,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLockedDialog(BuildContext context, StickerPack pack, AppLocalizations l10n) {
    AuroraDialog.show(
      context,
      title: l10n.drawStickerLockedTitle,
      message: l10n.drawStickerLockedMessage,
      confirmLabel: l10n.commonDone,
    );
  }
}

class _EmptyStickerState extends StatelessWidget {
  const _EmptyStickerState({required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: KdsTypography.label.copyWith(fontSize: 12)),
            Text(
              subtitle, 
              textAlign: TextAlign.center,
              style: KdsTypography.caption.copyWith(
                fontSize: 10, 
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StickerGrid extends StatelessWidget {
  const _StickerGrid({
    required this.stickers,
    required this.selectedStickerId,
    required this.favoriteStickerIds,
    required this.onStickerSelected,
    required this.onToggleFavorite,
  });

  final List<StickerDefinition> stickers;
  final String selectedStickerId;
  final Set<String> favoriteStickerIds;
  final ValueChanged<String> onStickerSelected;
  final ValueChanged<String> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: stickers.length,
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm),
      separatorBuilder: (_, __) => const SizedBox(width: KdsSpacing.md),
      itemBuilder: (context, index) {
        final sticker = stickers[index];
        final isSelected = selectedStickerId == sticker.id;
        final isFavorited = favoriteStickerIds.contains(sticker.id);
        final colorScheme = Theme.of(context).colorScheme;

        return GestureDetector(
          onTap: () => onStickerSelected(sticker.id),
          child: AnimatedScale(
            duration: const Duration(milliseconds: 150),
            scale: isSelected ? 1.1 : 1.0,
            child: Container(
              width: 75,
              decoration: BoxDecoration(
                color: isSelected 
                    ? colorScheme.primary.withValues(alpha: 0.15) 
                    : Colors.white.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? colorScheme.primary : Colors.white.withValues(alpha: 0.2),
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.2),
                    blurRadius: 10,
                  )
                ] : null,
              ),
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(sticker.assetPath, style: const TextStyle(fontSize: 28)),
                        const SizedBox(height: 4),
                        Text(
                          sticker.name,
                          style: KdsTypography.caption.copyWith(
                            fontSize: 8,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => onToggleFavorite(sticker.id),
                      child: Icon(
                        isFavorited ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        size: 14,
                        color: isFavorited ? colorScheme.primary : colorScheme.onSurface.withValues(alpha: 0.3),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BrushContextPanel extends StatelessWidget {
  const _BrushContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.all(KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Brush Style
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final type in BrushType.values)
                  Padding(
                    padding: const EdgeInsets.only(right: KdsSpacing.sm),
                    child: AuroraChoiceChip<BrushType>(
                      label: _brushLabel(type),
                      icon: _BrushStyleIcon(type: type, color: state.selectedColor),
                      value: type,
                      groupValue: state.selectedBrushType,
                      onSelected: (val) => controller.setBrushType(val),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: KdsSpacing.md),
          // Palette
          _PaletteRow(
            colors: DrawingPalette.row1,
            selectedColor: state.selectedColor,
            onColorSelected: controller.setColor,
            customColor: state.customColor,
            onCustomTap: () => _showColorPicker(context, state, controller, l10n),
            l10n: l10n,
          ),
          const SizedBox(height: KdsSpacing.sm),
          _PaletteRow(
            colors: DrawingPalette.row2,
            selectedColor: state.selectedColor,
            onColorSelected: controller.setColor,
            customColor: state.customColor,
            onCustomTap: () => _showColorPicker(context, state, controller, l10n),
            l10n: l10n,
          ),
          const SizedBox(height: KdsSpacing.md),
          // Size
          _SizeSelector(state: state, controller: controller),
        ],
      ),
    );
  }
}

class _BrushStyleIcon extends StatelessWidget {
  const _BrushStyleIcon({required this.type, required this.color});
  final BrushType type;
  final int color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: Color(color).withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(_brushTypeIcon(type), size: 10, color: Color(color)),
      ),
    );
  }
}

class _EraserContextPanel extends StatelessWidget {
  const _EraserContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.all(KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.drawToolEraser, style: KdsTypography.label),
          const SizedBox(height: KdsSpacing.sm),
          _SizeSelector(state: state, controller: controller),
        ],
      ),
    );
  }
}

class _ShapesContextPanel extends StatelessWidget {
  const _ShapesContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.all(KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Shapes Selector (Scrollable)
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: ShapeType.values.length,
              separatorBuilder: (_, __) => const SizedBox(width: KdsSpacing.sm),
              itemBuilder: (context, index) {
                final type = ShapeType.values[index];
                return AuroraChoiceChip<ShapeType>(
                  label: _shapeLabel(type),
                  icon: _ShapeIcon(type: type, color: state.selectedColor),
                  value: type,
                  groupValue: state.selectedShape,
                  onSelected: (val) => controller.setShape(val),
                );
              },
            ),
          ),
          const SizedBox(height: KdsSpacing.md),
          // Palette
          _PaletteRow(
            colors: DrawingPalette.row1,
            selectedColor: state.selectedColor,
            onColorSelected: controller.setColor,
            customColor: state.customColor,
            onCustomTap: () => _showColorPicker(context, state, controller, l10n),
            l10n: l10n,
          ),
          const SizedBox(height: KdsSpacing.sm),
          _PaletteRow(
            colors: DrawingPalette.row2,
            selectedColor: state.selectedColor,
            onColorSelected: controller.setColor,
            customColor: state.customColor,
            onCustomTap: () => _showColorPicker(context, state, controller, l10n),
            l10n: l10n,
          ),
          const SizedBox(height: KdsSpacing.md),
          // Size
          _SizeSelector(state: state, controller: controller),
        ],
      ),
    );
  }
}

class _ShapeIcon extends StatelessWidget {
  const _ShapeIcon({required this.type, required this.color});
  final ShapeType type;
  final int color;

  @override
  Widget build(BuildContext context) {
    return Text(
      _shapeIcon(type),
      style: TextStyle(
        fontSize: 14,
        color: Color(color),
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _SizeSelector extends StatelessWidget {
  const _SizeSelector({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  static const _sizes = [2.0, 4.0, 8.0];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final size in _sizes) ...[
            AuroraChoiceChip<double>(
              label: _sizeLabel(size, l10n),
              value: size,
              groupValue: state.selectedSize,
              onSelected: (val) => controller.setSize(val),
            ),
            if (size != _sizes.last) const SizedBox(width: KdsSpacing.sm),
          ],
        ],
      ),
    );
  }
}

// Helper methods moved out of DrawingToolbar class for cleanliness

String _sizeLabel(double size, AppLocalizations l10n) {
  if (size <= 2.0) return l10n.drawSizeSmall;
  if (size <= 4.0) return l10n.drawSizeMedium;
  return l10n.drawSizeLarge;
}

String _shapeIcon(ShapeType type) {
  switch (type) {
    case ShapeType.line: return '─';
    case ShapeType.rectangle: return '□';
    case ShapeType.circle: return '○';
    case ShapeType.triangle: return '△';
    case ShapeType.star: return '★';
    case ShapeType.heart: return '♥';
    case ShapeType.arrow: return '➜';
  }
}

String _shapeLabel(ShapeType type) {
  final name = type.name;
  return name[0].toUpperCase() + name.substring(1);
}

IconData _brushTypeIcon(BrushType type) {
  switch (type) {
    case BrushType.pencil: return Icons.edit_outlined;
    case BrushType.marker: return Icons.gesture_outlined;
    case BrushType.crayon: return Icons.draw_outlined;
    case BrushType.paintBrush: return Icons.brush_outlined;
    case BrushType.neon: return Icons.auto_awesome_outlined;
  }
}

String _brushLabel(BrushType type) {
  switch (type) {
    case BrushType.pencil: return 'Pencil';
    case BrushType.marker: return 'Marker';
    case BrushType.crayon: return 'Crayon';
    case BrushType.paintBrush: return 'Paint Brush';
    case BrushType.neon: return 'Neon';
  }
}

String _stampEmoji(StampType type) {
  return StampLibrary.getDefinition(type).emoji;
}

String _stampLabel(StampType type) {
  return StampLibrary.getDefinition(type).name;
}

class _BackgroundContextPanel extends StatefulWidget {
  const _BackgroundContextPanel({required this.state, required this.controller});

  final DrawingState state;
  final DrawingController controller;

  @override
  State<_BackgroundContextPanel> createState() => _BackgroundContextPanelState();
}

class _BackgroundContextPanelState extends State<_BackgroundContextPanel> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  static final _categories = BackgroundCategory.values;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuroraGlassSurface(
      borderRadius: KdsRadius.xlRadius,
      padding: const EdgeInsets.only(bottom: KdsSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: colorScheme.primary,
            unselectedLabelColor: colorScheme.onSurface.withValues(alpha: 0.5),
            indicatorColor: colorScheme.primary,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 3,
            dividerColor: Colors.transparent,
            labelStyle: KdsTypography.label.copyWith(fontSize: 12),
            tabs: [
              for (final cat in _categories)
                Tab(text: cat.name[0].toUpperCase() + cat.name.substring(1)),
            ],
          ),
          const SizedBox(height: KdsSpacing.sm),
          SizedBox(
            height: 90,
            child: TabBarView(
              controller: _tabController,
              children: [
                for (final category in _categories)
                  _BackgroundGrid(
                    backgrounds: BackgroundLibrary.byCategory(category),
                    selectedBackgroundId: widget.state.selectedBackgroundId,
                    onBackgroundSelected: widget.controller.setBackground,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundGrid extends StatelessWidget {
  const _BackgroundGrid({
    required this.backgrounds,
    required this.selectedBackgroundId,
    required this.onBackgroundSelected,
  });

  final List<BackgroundDefinition> backgrounds;
  final String selectedBackgroundId;
  final ValueChanged<String> onBackgroundSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: backgrounds.length,
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm),
      separatorBuilder: (_, __) => const SizedBox(width: KdsSpacing.md),
      itemBuilder: (context, index) {
        final bg = backgrounds[index];
        final isSelected = selectedBackgroundId == bg.id;
        final colorScheme = Theme.of(context).colorScheme;

        return GestureDetector(
          onTap: () => onBackgroundSelected(bg.id),
          child: AnimatedScale(
            duration: const Duration(milliseconds: 150),
            scale: isSelected ? 1.1 : 1.0,
            child: Container(
              width: 80,
              decoration: BoxDecoration(
                color: isSelected 
                    ? colorScheme.primary.withValues(alpha: 0.15) 
                    : Colors.white.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? colorScheme.primary : Colors.white.withValues(alpha: 0.2),
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.2),
                    blurRadius: 10,
                  )
                ] : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: bg.type == BackgroundType.color ? bg.color : Colors.grey[200],
                      gradient: bg.type == BackgroundType.gradient ? bg.gradient : null,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: bg.type == BackgroundType.pattern 
                        ? Center(child: Text(bg.icon ?? '', style: const TextStyle(fontSize: 20)))
                        : null,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    bg.name,
                    style: KdsTypography.caption.copyWith(
                      fontSize: 8,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

void _showColorPicker(BuildContext context, DrawingState state, DrawingController controller, AppLocalizations l10n) {
  Color pickedColor = Color(state.customColor);

  AuroraDialog.show(
    context,
    title: l10n.drawCustomColorTitle,
    content: SizedBox(
      width: 300,
      child: SingleChildScrollView(
        child: ColorPicker(
          pickerColor: pickedColor,
          onColorChanged: (color) => pickedColor = color,
          pickerAreaHeightPercent: 0.7,
          enableAlpha: false,
          displayThumbColor: true,
          paletteType: PaletteType.hsvWithHue,
          labelTypes: const [],
        ),
      ),
    ),
    confirmLabel: l10n.commonApply,
    onConfirm: () {
      controller.setCustomColor(pickedColor.toARGB32());
      Navigator.of(context).pop();
    },
    cancelLabel: l10n.commonCancel,
  );
}

class _PaletteRow extends StatelessWidget {
  const _PaletteRow({
    required this.colors,
    required this.selectedColor,
    required this.onColorSelected,
    required this.customColor,
    required this.onCustomTap,
    required this.l10n,
  });

  final List<PaletteColor> colors;
  final int selectedColor;
  final ValueChanged<int> onColorSelected;
  final int customColor;
  final VoidCallback onCustomTap;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final color in colors)
            _PaletteItem(
              color: color,
              isSelected: selectedColor == (color.isCustom ? customColor : color.value),
              customColorValue: color.isCustom ? customColor : null,
              onTap: color.isCustom ? onCustomTap : () => onColorSelected(color.value),
            ),
        ],
      ),
    );
  }
}

class _PaletteItem extends StatelessWidget {
  const _PaletteItem({
    required this.color,
    required this.isSelected,
    required this.onTap,
    this.customColorValue,
  });

  final PaletteColor color;
  final bool isSelected;
  final VoidCallback onTap;
  final int? customColorValue;

  @override
  Widget build(BuildContext context) {
    final displayColorValue = customColorValue ?? color.value;
    
    return Tooltip(
      message: color.name,
      child: GestureDetector(
        key: Key('color_${color.isCustom ? 'custom' : color.value}'),
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 150),
          scale: isSelected ? 1.15 : 1.0,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 32,
            height: 32,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: Color(displayColorValue),
              shape: BoxShape.circle,
              boxShadow: isSelected ? [
                BoxShadow(
                  color: Color(displayColorValue).withValues(alpha: 0.4),
                  blurRadius: 10,
                  spreadRadius: 2,
                )
              ] : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                )
              ],
              border: Border.all(
                color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.5),
                width: isSelected ? 2.5 : 1.5,
              ),
            ),
            child: color.isCustom && !isSelected 
                ? const Icon(Icons.add, size: 14, color: Colors.white70) 
                : null,
          ),
        ),
      ),
    );
  }
}
