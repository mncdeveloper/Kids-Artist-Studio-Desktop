import 'package:flutter/material.dart';

import '../../design_tokens/radius.dart';
import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';

/// Password input with a visibility-toggle suffix icon.
class AuroraPasswordField extends StatefulWidget {
  const AuroraPasswordField({
    this.controller,
    this.label = 'Password',
    this.errorText,
    this.onChanged,
    super.key,
  });

  final TextEditingController? controller;
  final String label;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  @override
  State<AuroraPasswordField> createState() => _AuroraPasswordFieldState();
}

class _AuroraPasswordFieldState extends State<AuroraPasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.label, style: KdsTypography.label.copyWith(color: colorScheme.onSurface)),
        const SizedBox(height: KdsSpacing.xs),
        TextField(
          controller: widget.controller,
          obscureText: _obscured,
          onChanged: widget.onChanged,
          style: KdsTypography.body.copyWith(color: colorScheme.onSurface),
          decoration: InputDecoration(
            errorText: widget.errorText,
            filled: true,
            fillColor: colorScheme.surfaceContainerHighest,
            suffixIcon: IconButton(
              icon: Icon(
                _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              onPressed: () => setState(() => _obscured = !_obscured),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.sm),
            border: OutlineInputBorder(borderRadius: KdsRadius.mdRadius, borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderRadius: KdsRadius.mdRadius, borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(
              borderRadius: KdsRadius.mdRadius,
              borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
