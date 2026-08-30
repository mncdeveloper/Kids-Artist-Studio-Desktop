import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import 'package:url_launcher/url_launcher.dart';
import '../../../../app/localization/app_language.dart';
import '../../../../app/providers/service_providers.dart';
import '../../../../app/theme/theme_manager.dart';
import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../../../core/services/app_info_service.dart';
import '../widgets/rate_us_dialog.dart';
import '../../application/state/settings_state.dart';
import '../../domain/entities/app_settings.dart';
import '../controllers/settings_controller.dart';

/// Functional Settings tab (Feature-01).
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(settingsControllerProvider.notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(settingsControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    ref.listen<SettingsState>(settingsControllerProvider, (previous, next) {
      if (next.hasError &&
          previous?.error != next.error &&
          next.settings != AppSettings.defaults()) {
        AuroraSnackBar.show(
          context,
          message: l10n.settingsErrorMessage,
          variant: AuroraSnackBarVariant.error,
        );
      }
    });

    return AuroraScaffold(
      bottomPadding: 80,
      body: switch (state) {
        SettingsState(isLoading: true) => AppLoadingView(
            label: l10n.settingsLoading,
          ),
        SettingsState(hasError: true) when state.settings == AppSettings.defaults() =>
          AppErrorView(
            title: l10n.settingsErrorTitle,
            message: l10n.settingsErrorMessage,
            onRetry: () => ref.read(settingsControllerProvider.notifier).load(),
          ),
        _ => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: _buildSettingsForm(context, state, l10n),
          ),
        ),
      },
    );
  }

  Widget _buildSettingsForm(BuildContext context, SettingsState state, AppLocalizations l10n) {
    final settings = state.settings;

    return ListView(
      children: [
        AuroraSectionHeader(title: l10n.settingsTitle),
        const SizedBox(height: KdsSpacing.xl),
        _sectionLabel(context, l10n.settingsSectionAppearance),
        _themeSection(context, settings, l10n),
        const SizedBox(height: KdsSpacing.lg),
        _sectionLabel(context, l10n.settingsSectionLanguage),
        _languageSection(context, settings, l10n),
        const SizedBox(height: KdsSpacing.lg),
        _sectionLabel(context, l10n.settingsSectionSound),
        _soundSection(context, settings, l10n),
        const SizedBox(height: KdsSpacing.lg),
        _sectionLabel(context, l10n.settingsSectionData),
        _dataSection(context, l10n),
        const SizedBox(height: KdsSpacing.lg),
        _sectionLabel(context, l10n.settingsSectionAbout),
        _aboutSection(context, l10n),
        const SizedBox(height: KdsSpacing.lg),
        _sectionLabel(context, l10n.settingsSectionInfo),
        _infoSection(context, l10n),
        const SizedBox(height: KdsSpacing.xl),
      ],
    );
  }

  Widget _sectionLabel(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.only(top: KdsSpacing.sm, bottom: KdsSpacing.sm),
      child: Text(
        label,
        style: KdsTypography.label.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
        ),
      ),
    );
  }

  Widget _themeSection(BuildContext context, AppSettings settings, AppLocalizations l10n) {
    return AuroraGlassSurface(
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm, vertical: KdsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm),
            child: Text(l10n.settingsThemeTitle, style: KdsTypography.label),
          ),
          const SizedBox(height: KdsSpacing.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.sm),
            child: Wrap(
              spacing: KdsSpacing.sm,
              runSpacing: KdsSpacing.sm,
              children: [
                for (final mode in AppThemeMode.values)
                  AuroraChoiceChip<AppThemeMode>(
                    label: _themeLabel(mode, l10n),
                    value: mode,
                    groupValue: settings.themeMode,
                    onSelected: (selected) =>
                        ref.read(settingsControllerProvider.notifier).setThemeMode(selected),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _themeLabel(AppThemeMode mode, AppLocalizations l10n) => switch (mode) {
        AppThemeMode.light => l10n.settingsThemeLight,
        AppThemeMode.dark => l10n.settingsThemeDark,
      };

  Widget _languageSection(BuildContext context, AppSettings settings, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;

    return AuroraGlassSurface(
      padding: EdgeInsets.zero,
      child: AuroraSettingsTile(
        title: l10n.settingsLanguageTitle,
        subtitle: l10n.settingsLanguageSubtitle,
        icon: Icons.language_outlined,
        onTap: () => _showLanguagePicker(context, settings, l10n),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _languageLabel(settings.language, l10n),
              style: KdsTypography.bodySmall.copyWith(color: colorScheme.onSurface.withValues(alpha: 0.7)),
            ),
            const SizedBox(width: KdsSpacing.xs),
            Icon(Icons.chevron_right, size: 20, color: colorScheme.onSurface.withValues(alpha: 0.4)),
          ],
        ),
      ),
    );
  }

  String _languageLabel(AppLanguage language, AppLocalizations l10n) => switch (language) {
        AppLanguage.system => l10n.languageSystemDefault,
        AppLanguage.english => l10n.languageEnglish,
        AppLanguage.spanish => l10n.languageSpanish,
        AppLanguage.french => l10n.languageFrench,
        AppLanguage.german => l10n.languageGerman,
        AppLanguage.hindi => l10n.languageHindi,
        AppLanguage.portuguese => l10n.languagePortuguese,
      };

  void _showLanguagePicker(BuildContext context, AppSettings settings, AppLocalizations l10n) {
    AuroraDialog.show(
      context,
      title: l10n.settingsLanguageTitle,
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 400),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final lang in AppLanguage.values)
                _LanguageItem(
                  label: _languageLabel(lang, l10n),
                  isSelected: settings.language == lang,
                  onTap: () {
                    Navigator.of(context).pop();
                    ref.read(settingsControllerProvider.notifier).setLanguage(lang);
                  },
                ),
            ],
          ),
        ),
      ),
      cancelLabel: l10n.commonCancel,
    );
  }

  Widget _soundSection(BuildContext context, AppSettings settings, AppLocalizations l10n) {
    return AuroraGlassSurface(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          AuroraSettingsTile(
            title: l10n.settingsSoundTitle,
            subtitle: l10n.settingsSoundSubtitle,
            icon: Icons.volume_up_outlined,
            trailing: Switch(
              value: settings.soundEnabled,
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (enabled) =>
                  ref.read(settingsControllerProvider.notifier).setSoundEnabled(enabled),
            ),
          ),
          const AuroraDivider(indent: KdsSpacing.xxl),
          AuroraSettingsTile(
            title: l10n.settingsHapticsTitle,
            subtitle: l10n.settingsHapticsSubtitle,
            icon: Icons.vibration_outlined,
            trailing: Switch(
              value: settings.hapticsEnabled,
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (enabled) =>
                  ref.read(settingsControllerProvider.notifier).setHapticsEnabled(enabled),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dataSection(BuildContext context, AppLocalizations l10n) {
    return AuroraGlassSurface(
      padding: EdgeInsets.zero,
      child: AuroraSettingsTile(
        title: l10n.settingsResetTitle,
        subtitle: l10n.settingsResetSubtitle,
        icon: Icons.restart_alt_outlined,
        onTap: () => _confirmReset(l10n),
      ),
    );
  }

  Widget _aboutSection(BuildContext context, AppLocalizations l10n) {
    return AuroraGlassSurface(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          AuroraSettingsTile(
            title: l10n.rateUsAction,
            icon: Icons.star_outline,
            onTap: () => RateUsDialog.show(context, ref),
          ),
          const AuroraDivider(indent: KdsSpacing.xxl),
          AuroraSettingsTile(
            title: l10n.settingsSimilarAppsTitle,
            subtitle: l10n.settingsSimilarAppsSubtitle,
            icon: Icons.auto_awesome_outlined,
            onTap: () => _handleExternalLink(
              context,
              'https://play.google.com/store/apps/details?id=com.mncdev.kidsdrawing1',
            ),
          ),
          const AuroraDivider(indent: KdsSpacing.xxl),
          AuroraSettingsTile(
            title: l10n.settingsMoreAppsTitle,
            subtitle: l10n.settingsMoreAppsSubtitle,
            icon: Icons.apps_outlined,
            onTap: () => _handleExternalLink(
              context,
              'https://play.google.com/store/apps/dev?id=6332864007738524197',
            ),
          ),
          const AuroraDivider(indent: KdsSpacing.xxl),
          AuroraSettingsTile(
            title: l10n.settingsQuestionsTitle,
            subtitle: l10n.settingsQuestionsSubtitle,
            icon: Icons.lightbulb_outline,
            onTap: () => _handleExternalLink(
              context,
              'https://www.mncdeveloper.site/contact',
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleExternalLink(BuildContext context, String url) async {
    if (await ParentalGate.show(context)) {
      final uri = Uri.parse(url);
      final l10n = AppLocalizations.of(context)!;
      try {
        // Phase R1: Use direct launch for better compatibility with Android 11+
        // visibility changes. launchUrl returns false if it fails.
        final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
        
        if (!launched && context.mounted) {
          AuroraSnackBar.show(
            context,
            message: l10n.commonCouldNotOpenLink,
            variant: AuroraSnackBarVariant.error,
          );
        }
      } catch (e) {
        if (context.mounted) {
          AuroraSnackBar.show(
            context,
            message: l10n.commonErrorOccurred,
            variant: AuroraSnackBarVariant.error,
          );
        }
      }
    }
  }

  Widget _infoSection(BuildContext context, AppLocalizations l10n) {
    return AuroraGlassSurface(
      padding: EdgeInsets.zero,
      child: FutureBuilder<AppInfo>(
        future: ref.read(ServiceProviders.appInfoService).getAppInfo(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Padding(
              padding: EdgeInsets.all(KdsSpacing.md),
              child: Center(child: AuroraLoading()),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return AuroraSettingsTile(
              title: l10n.settingsSectionInfo,
              subtitle: l10n.settingsErrorMessage,
              icon: Icons.info_outline,
            );
          }

          final info = snapshot.data!;
          return Column(
            children: [
              AuroraSettingsTile(
                title: l10n.settingsVersionTitle,
                trailing: Text(info.version, style: KdsTypography.bodySmall),
                icon: Icons.info_outline,
              ),
              const AuroraDivider(indent: KdsSpacing.xxl),
              AuroraSettingsTile(
                title: l10n.settingsPlatformTitle,
                trailing: Text(info.platformName, style: KdsTypography.bodySmall),
                icon: Icons.computer_outlined,
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmReset(AppLocalizations l10n) async {
    await AuroraDialog.show(
      context,
      title: l10n.settingsResetDialogTitle,
      message: l10n.settingsResetDialogMessage,
      confirmLabel: l10n.settingsResetConfirm,
      cancelLabel: l10n.commonCancel,
      onConfirm: () async {
        Navigator.of(context).pop();
        final controller = ref.read(settingsControllerProvider.notifier);
        await controller.resetSettings();
        if (!mounted) return;
        if (!ref.read(settingsControllerProvider).hasError) {
          AuroraSnackBar.show(
            context,
            message: l10n.settingsResetSuccess,
            variant: AuroraSnackBarVariant.success,
          );
        }
      },
    );
  }
}

class _LanguageItem extends StatelessWidget {
  const _LanguageItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onTap,
      title: Text(
        label,
        style: KdsTypography.body.copyWith(
          color: isSelected ? colorScheme.primary : colorScheme.onSurface,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: colorScheme.primary)
          : null,
    );
  }
}
