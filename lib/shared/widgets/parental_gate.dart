import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';
import '../../kds/kds.dart';

/// A simple math-based parental gate (Release 1).
///
/// Ensures an adult is performing the action before leaving the app
/// to an external URL or performing sensitive operations.
abstract final class ParentalGate {
  const ParentalGate._();

  /// Shows the parental gate dialog. Returns `true` if the challenge
  /// was solved correctly, `false` otherwise.
  static Future<bool> show(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final random = math.Random();
    
    // Generate simple math problem: A + B = ? (A: 1-10, B: 1-10)
    final a = 1 + random.nextInt(9);
    final b = 1 + random.nextInt(9);
    final expectedSum = a + b;
    
    final controller = TextEditingController();
    bool solved = false;

    await AuroraDialog.show(
      context,
      title: l10n.parentalGateTitle,
      message: l10n.parentalGateMessage,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.parentalGateQuestion(a, b),
            style: KdsTypography.headline.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: KdsSpacing.md),
          AuroraTextField(
            controller: controller,
            hint: '?',
            keyboardType: TextInputType.number,
            autofocus: true,
          ),
        ],
      ),
      confirmLabel: l10n.commonContinue,
      onConfirm: () {
        final answer = int.tryParse(controller.text);
        if (answer == expectedSum) {
          solved = true;
          Navigator.of(context).pop();
        } else {
          // Visual feedback for wrong answer (optional, here we just keep dialog open)
          // or we can close it with false. Requirement says "lightweight".
          AuroraSnackBar.show(
            context, 
            message: l10n.commonTryAgain, 
            variant: AuroraSnackBarVariant.error,
          );
        }
      },
      cancelLabel: l10n.commonCancel,
    );

    return solved;
  }
}
