import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:boshra/l10n/app_localizations.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/widgets/blur_loading_overlay.dart';
import '../../../azkar/presentation/providers/azkar_provider.dart';

class LanguageBottomSheet extends StatelessWidget {
  final BuildContext parentContext;

  const LanguageBottomSheet({super.key, required this.parentContext});

  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'ar', 'name': 'العربية'},
    {'code': 'en', 'name': 'English'},
    {'code': 'id', 'name': 'Bahasa Indonesia'},
    {'code': 'tr', 'name': 'Türkçe'},
    {'code': 'bn', 'name': 'বাংলা'},
    {'code': 'de', 'name': 'Deutsch'},
    {'code': 'fr', 'name': 'Français'},
    {'code': 'es', 'name': 'Español'},
    {'code': 'it', 'name': 'Italiano'},
    {'code': 'fa', 'name': 'فارسی'},
    {'code': 'ur', 'name': 'اردو'},
    {'code': 'hi', 'name': 'हिन्दी'},
  ];

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LanguageBottomSheet(parentContext: context),
    );
  }

  static bool _switching = false;

  void _onLanguageSelected(BuildContext context, String langCode) async {
    if (_switching) return;
    final currentCode = parentContext.read<LocaleProvider>().locale.languageCode;
    if (currentCode == langCode) {
      Navigator.pop(context);
      return;
    }

    _switching = true;
    // Close BottomSheet
    Navigator.pop(context);

    // Show brief transition overlay only while async language reload runs (zero artificial delay)
    BlurLoadingOverlay.show(parentContext);
    try {
      if (parentContext.mounted) {
        await parentContext.read<LocaleProvider>().changeLanguage(langCode);
        if (parentContext.mounted) {
          await parentContext.read<AzkarProvider>().loadAzkarForLanguage(langCode, force: true);
        }
      }
    } finally {
      if (parentContext.mounted) {
        BlurLoadingOverlay.hide(parentContext);
      }
      _switching = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    
    // Fallback to English if not set
    final currentLang = context.watch<LocaleProvider>().locale.languageCode;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? colorScheme.surfaceContainerHighest : const Color(0xFFF9F7F3),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 24),
            
            Text(
              AppLocalizations.of(context)!.appLanguage,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            
            const SizedBox(height: 24),
            
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.62,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? colorScheme.surface : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark ? colorScheme.outlineVariant : Colors.black.withValues(alpha: 0.05),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: supportedLanguages.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  indent: 20,
                  endIndent: 20,
                  color: isDark ? colorScheme.outlineVariant : Colors.black.withValues(alpha: 0.05),
                ),
                itemBuilder: (context, index) {
                  final lang = supportedLanguages[index];
                  final isSelected = lang['code'] == currentLang;
                  
                  return InkWell(
                    onTap: () => _onLanguageSelected(context, lang['code']!),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      child: Row(
                        children: [
                          Icon(
                            Icons.language,
                            color: isSelected 
                                ? colorScheme.primary
                                : colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                            size: 20,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              lang['name']!,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                color: isSelected 
                                    ? colorScheme.primary
                                    : colorScheme.onSurface,
                              ),
                            ),
                          ),
                          if (isSelected)
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.check,
                                size: 16,
                                color: colorScheme.onPrimary,
                              ),
                            )
                          else
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                                  width: 2,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
                ),
              ),
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
