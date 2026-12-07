import 'package:flutter/material.dart';
import 'package:yuuna/pages.dart';
import 'package:yuuna/utils.dart';

/// Material 3 dialog allowing the user to configure Light, Dark, AMOLED Black,
/// and Material You Dynamic Color settings with instant live preview.
class ThemeDialogPage extends BasePage {
  /// Create an instance of this dialog.
  const ThemeDialogPage({super.key});

  @override
  BasePageState<ThemeDialogPage> createState() => _ThemeDialogPageState();
}

enum _AppThemeOption { light, dark, amoled }

class _ThemeDialogPageState extends BasePageState<ThemeDialogPage> {
  _AppThemeOption get _currentOption {
    if (!appModel.isDarkMode) {
      return _AppThemeOption.light;
    }
    return appModel.isAmoledDark
        ? _AppThemeOption.amoled
        : _AppThemeOption.dark;
  }

  Future<void> _selectOption(_AppThemeOption option) async {
    switch (option) {
      case _AppThemeOption.light:
        await appModel.setDarkMode(false);
        break;
      case _AppThemeOption.dark:
        await appModel.setAmoledDark(false);
        await appModel.setDarkMode(true);
        break;
      case _AppThemeOption.amoled:
        await appModel.setAmoledDark(true);
        await appModel.setDarkMode(true);
        break;
    }
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      icon: Icon(Icons.palette_outlined, color: colorScheme.primary, size: 28),
      title: Text(t.theme_settings_title),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.theme_mode_label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 12),
              _buildModeOption(
                option: _AppThemeOption.light,
                title: t.theme_mode_light,
                icon: Icons.light_mode_outlined,
                selectedIcon: Icons.light_mode,
              ),
              const SizedBox(height: 8),
              _buildModeOption(
                option: _AppThemeOption.dark,
                title: t.theme_mode_dark,
                icon: Icons.dark_mode_outlined,
                selectedIcon: Icons.dark_mode,
              ),
              const SizedBox(height: 8),
              _buildModeOption(
                option: _AppThemeOption.amoled,
                title: t.theme_mode_amoled,
                icon: Icons.contrast_outlined,
                selectedIcon: Icons.contrast,
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                secondary: Icon(
                  Icons.color_lens_outlined,
                  color: colorScheme.primary,
                ),
                title: Text(
                  t.theme_dynamic_color,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                subtitle: Text(
                  t.theme_dynamic_color_subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
            ],
          ),
        ),
      ),
      actions: [
        FilledButton.tonal(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.dialog_done),
        ),
      ],
    );
  }

  Widget _buildModeOption({
    required _AppThemeOption option,
    required String title,
    required IconData icon,
    required IconData selectedIcon,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool isSelected = _currentOption == option;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => _selectOption(option),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.secondaryContainer
              : colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant.withValues(alpha: 0.5),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: isSelected
                  ? colorScheme.onSecondaryContainer
                  : colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected
                          ? colorScheme.onSecondaryContainer
                          : colorScheme.onSurface,
                    ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: colorScheme.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
