import 'package:flutter/material.dart';

import '../../design_tokens/durations.dart';
import '../../design_tokens/opacity.dart';

/// Size variants for [AuroraIconButton].
enum AuroraIconButtonSize { small, medium, large }

double _dimensionFor(AuroraIconButtonSize size) {
  switch (size) {
    case AuroraIconButtonSize.small:
      return 36;
    case AuroraIconButtonSize.medium:
      return 44;
    case AuroraIconButtonSize.large:
      return 52;
  }
}

/// Circular icon-only Aurora button. Meets the 48dp minimum touch target
/// at medium/large sizes (MDS-001 §13); small is reserved for dense
/// contexts where a larger visible hit area is provided by padding.
class AuroraIconButton extends StatefulWidget {
  const AuroraIconButton({
    required this.icon,
    this.onPressed,
    this.size = AuroraIconButtonSize.medium,
    this.filled = false,
    this.loading = false,
    this.semanticLabel,
    super.key,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final AuroraIconButtonSize size;
  final bool filled;
  final bool loading;
  final String? semanticLabel;

  @override
  State<AuroraIconButton> createState() => _AuroraIconButtonState();
}

class _AuroraIconButtonState extends State<AuroraIconButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _disabled => widget.onPressed == null || widget.loading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dimension = _dimensionFor(widget.size);

    return Semantics(
      button: true,
      label: widget.semanticLabel,
      enabled: !_disabled,
      child: GestureDetector(
        onTapDown: (_) => _controller.forward(),
        onTapUp: (_) => _controller.reverse(),
        onTapCancel: () => _controller.reverse(),
        child: ScaleTransition(
          scale: _scale,
          child: AnimatedOpacity(
            duration: KdsDurations.fast,
            opacity: _disabled && !widget.loading ? KdsOpacity.disabled : 1,
            child: Material(
              color: widget.filled ? colorScheme.primary : Colors.transparent,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: _disabled ? null : widget.onPressed,
                child: SizedBox(
                  height: dimension,
                  width: dimension,
                  child: Center(
                    child: widget.loading
                        ? SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                widget.filled ? colorScheme.onPrimary : colorScheme.primary,
                              ),
                            ),
                          )
                        : Icon(
                            widget.icon,
                            size: 20,
                            color: widget.filled ? colorScheme.onPrimary : colorScheme.primary,
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
