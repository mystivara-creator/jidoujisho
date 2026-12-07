import 'package:external_app_launcher/external_app_launcher.dart';
import 'package:flutter/material.dart';
import 'package:yuuna/language.dart';
import 'package:yuuna/pages.dart';
import 'package:yuuna/utils.dart';

/// Full-screen Material 3 first-install onboarding wizard for Jidousha.
/// Guides new users through language selection, dictionary import, AnkiDroid
/// setup, and Material 3 theme personalization.
class OnboardingPage extends BasePage {
  /// Create an instance of the onboarding wizard.
  const OnboardingPage({
    this.isFirstTime = true,
    super.key,
  });

  /// Whether this onboarding is running during initial installation.
  final bool isFirstTime;

  @override
  BasePageState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends BasePageState<OnboardingPage> {
  static const int _totalSteps = 5;

  final PageController _pageController = PageController();
  int _currentStep = 0;

  bool _ankiInstalled = false;
  bool _ankiGranted = false;
  bool _checkingAnki = false;

  @override
  void initState() {
    super.initState();
    _refreshAnkiStatus();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _refreshAnkiStatus() async {
    if (!mounted) {
      return;
    }
    setState(() {
      _checkingAnki = true;
    });
    final status = await appModelNoUpdate.checkAnkidroidStatus();
    if (!mounted) {
      return;
    }
    setState(() {
      _ankiInstalled = status['installed'] ?? false;
      _ankiGranted = status['granted'] ?? false;
      _checkingAnki = false;
    });
  }

  void _goToStep(int step) {
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finishOnboarding() async {
    await appModel.setLastSelectedDictionaryFormat(
      appModel.targetLanguage.standardFormat,
    );
    if (widget.isFirstTime && appModel.isFirstTimeSetup) {
      appModel.setFirstTimeSetupFlag();
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: !widget.isFirstTime,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Top bar with step progress and Skip action.
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          t.onboarding_step_indicator(
                            current: _currentStep + 1,
                            total: _totalSteps,
                          ),
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (_currentStep < _totalSteps - 1)
                          TextButton(
                            onPressed: _finishOnboarding,
                            child: Text(t.onboarding_skip),
                          )
                        else
                          const SizedBox(height: 40),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (_currentStep + 1) / _totalSteps,
                        minHeight: 6,
                        backgroundColor: colorScheme.surfaceContainerHighest,
                      ),
                    ),
                  ],
                ),
              ),

              // Main step pages.
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentStep = index;
                    });
                    if (index == 3) {
                      _refreshAnkiStatus();
                    }
                  },
                  children: [
                    _buildWelcomeStep(context),
                    _buildLanguageStep(context),
                    _buildDictionaryStep(context),
                    _buildAnkiStep(context),
                    _buildThemeStep(context),
                  ],
                ),
              ),

              // Bottom navigation bar.
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  border: Border(
                    top: BorderSide(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    if (_currentStep > 0)
                      OutlinedButton.icon(
                        onPressed: () => _goToStep(_currentStep - 1),
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: Text(t.onboarding_back),
                      )
                    else
                      const SizedBox.shrink(),
                    const Spacer(),
                    if (_currentStep < _totalSteps - 1)
                      FilledButton.icon(
                        onPressed: () => _goToStep(_currentStep + 1),
                        icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                        iconAlignment: IconAlignment.end,
                        label: Text(t.onboarding_next),
                      )
                    else
                      FilledButton.icon(
                        onPressed: _finishOnboarding,
                        icon: const Icon(Icons.rocket_launch_rounded, size: 18),
                        label: Text(t.onboarding_finish),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeStep(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/meta/icon.png',
                width: 84,
                height: 84,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            t.onboarding_welcome_title,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            t.onboarding_welcome_subtitle,
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 28),
          _buildFeatureCard(
            context: context,
            icon: Icons.smart_display_rounded,
            title: t.onboarding_feature_player_title,
            description: t.onboarding_feature_player_desc,
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context: context,
            icon: Icons.menu_book_rounded,
            title: t.onboarding_feature_reader_title,
            description: t.onboarding_feature_reader_desc,
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context: context,
            icon: Icons.auto_stories_rounded,
            title: t.onboarding_feature_dictionary_title,
            description: t.onboarding_feature_dictionary_desc,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: colorScheme.onSecondaryContainer,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageStep(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final List<Language> languages = appModel.languages.values.toList();
    final String currentLocaleTag = appModel.appLocale.toLanguageTag();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepHeader(
            context: context,
            icon: Icons.translate_rounded,
            title: t.onboarding_language_title,
            subtitle: t.onboarding_language_subtitle,
          ),
          const SizedBox(height: 24),
          Text(
            t.app_locale,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: JidoujishoLocalisations.localeNames.entries.map((entry) {
              final bool selected = currentLocaleTag == entry.key;
              return ChoiceChip(
                label: Text(entry.value),
                selected: selected,
                avatar: selected
                    ? Icon(Icons.check_rounded,
                        size: 18, color: colorScheme.onSecondaryContainer)
                    : null,
                onSelected: (_) async {
                  await appModel.setAppLocale(entry.key);
                  if (mounted) {
                    setState(() {});
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 28),
          Text(
            t.target_language,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 10),
          ...languages.map((language) {
            final bool selected =
                appModel.targetLanguage.languageName == language.languageName;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                color: selected ? colorScheme.secondaryContainer : null,
                child: ListTile(
                  leading: Icon(
                    Icons.language_rounded,
                    color: selected
                        ? colorScheme.onSecondaryContainer
                        : colorScheme.onSurfaceVariant,
                  ),
                  title: Text(
                    language.languageName,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected
                          ? colorScheme.onSecondaryContainer
                          : colorScheme.onSurface,
                    ),
                  ),
                  trailing: selected
                      ? Icon(Icons.check_circle_rounded,
                          color: colorScheme.primary)
                      : null,
                  onTap: () async {
                    await appModel.setTargetLanguage(language);
                    appModel.clearDictionaryResultsCache();
                    if (mounted) {
                      setState(() {});
                    }
                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDictionaryStep(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final int dictCount = appModel.dictionaries.length;
    final bool hasDicts = dictCount > 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepHeader(
            context: context,
            icon: Icons.auto_stories_rounded,
            title: t.onboarding_dictionary_title,
            subtitle: t.onboarding_dictionary_subtitle,
          ),
          const SizedBox(height: 24),
          Card(
            color: hasDicts
                ? colorScheme.primaryContainer.withValues(alpha: 0.45)
                : colorScheme.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(
                    hasDicts
                        ? Icons.check_circle_rounded
                        : Icons.library_books_outlined,
                    size: 32,
                    color: hasDicts
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      hasDicts
                          ? t.onboarding_dictionary_installed(count: dictCount)
                          : t.onboarding_dictionary_none,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () async {
                await appModel.showDictionaryMenu();
                if (mounted) {
                  setState(() {});
                }
              },
              icon: const Icon(Icons.file_upload_outlined),
              label: Text(t.onboarding_dictionary_import_btn),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: colorScheme.tertiaryContainer.withValues(alpha: 0.35),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    color: colorScheme.tertiary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      t.onboarding_dictionary_tip,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnkiStep(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    IconData statusIcon;
    Color statusColor;
    String statusText;

    if (_ankiInstalled && _ankiGranted) {
      statusIcon = Icons.check_circle_rounded;
      statusColor = colorScheme.primary;
      statusText = t.onboarding_anki_status_connected;
    } else if (_ankiInstalled) {
      statusIcon = Icons.lock_open_rounded;
      statusColor = colorScheme.tertiary;
      statusText = t.onboarding_anki_status_permission_needed;
    } else {
      statusIcon = Icons.info_outline_rounded;
      statusColor = colorScheme.onSurfaceVariant;
      statusText = t.onboarding_anki_status_not_installed;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepHeader(
            context: context,
            icon: Icons.style_rounded,
            title: t.onboarding_anki_title,
            subtitle: t.onboarding_anki_subtitle,
          ),
          const SizedBox(height: 24),
          Card(
            color: (_ankiInstalled && _ankiGranted)
                ? colorScheme.primaryContainer.withValues(alpha: 0.45)
                : colorScheme.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  if (_checkingAnki)
                    const SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  else
                    Icon(statusIcon, size: 32, color: statusColor),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      statusText,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () async {
                await appModel.requestAnkidroidPermissions();
                await Future.delayed(const Duration(milliseconds: 500));
                await _refreshAnkiStatus();
              },
              icon: const Icon(Icons.verified_user_outlined),
              label: Text(t.onboarding_anki_grant_btn),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _refreshAnkiStatus,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(t.onboarding_anki_recheck_btn),
            ),
          ),
          if (!_ankiInstalled) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () async {
                  await LaunchApp.openApp(
                    androidPackageName: 'com.ichi2.anki',
                    openStore: true,
                  );
                },
                icon: const Icon(Icons.open_in_new_rounded),
                label: Text(t.dialog_launch_ankidroid),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildThemeStep(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final bool isLight = !appModel.isDarkMode;
    final bool isDark = appModel.isDarkMode && !appModel.isAmoledDark;
    final bool isAmoled = appModel.isDarkMode && appModel.isAmoledDark;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepHeader(
            context: context,
            icon: Icons.palette_rounded,
            title: t.onboarding_theme_title,
            subtitle: t.onboarding_theme_subtitle,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildThemeChoiceCard(
                  context: context,
                  icon: Icons.light_mode_rounded,
                  label: t.theme_mode_light,
                  selected: isLight,
                  onTap: () async {
                    await appModel.setDarkMode(false);
                    if (mounted) {
                      setState(() {});
                    }
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildThemeChoiceCard(
                  context: context,
                  icon: Icons.dark_mode_rounded,
                  label: t.theme_mode_dark,
                  selected: isDark,
                  onTap: () async {
                    await appModel.setAmoledDark(false);
                    await appModel.setDarkMode(true);
                    if (mounted) {
                      setState(() {});
                    }
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildThemeChoiceCard(
                  context: context,
                  icon: Icons.contrast_rounded,
                  label: t.theme_mode_amoled,
                  selected: isAmoled,
                  onTap: () async {
                    await appModel.setAmoledDark(true);
                    await appModel.setDarkMode(true);
                    if (mounted) {
                      setState(() {});
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              secondary: Icon(
                Icons.color_lens_outlined,
                color: colorScheme.primary,
              ),
              title: Text(
                t.theme_dynamic_color,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                t.theme_dynamic_color_subtitle,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              value: appModel.useDynamicColor,
              onChanged: (value) async {
                await appModel.setUseDynamicColor(value);
                if (mounted) {
                  setState(() {});
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeChoiceCard({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
        decoration: BoxDecoration(
          color: selected
              ? colorScheme.secondaryContainer
              : colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? colorScheme.primary
                : colorScheme.outlineVariant.withValues(alpha: 0.6),
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 28,
              color: selected
                  ? colorScheme.onSecondaryContainer
                  : colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected
                    ? colorScheme.onSecondaryContainer
                    : colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepHeader({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            size: 28,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}
