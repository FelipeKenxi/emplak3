import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';

import '../providers/locale_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  static const String googleWebClientId =
      '288950992316-n2c3j6or86eq1ljcll06ochn4bi4rq4h.apps.googleusercontent.com';

  static const _languages = [
    _AppLanguage('ar', 'العربية', '🇸🇦'),
    _AppLanguage('bn', 'বাংলা', '🇧🇩'),
    _AppLanguage('de', 'Deutsch', '🇩🇪'),
    _AppLanguage('en', 'English', '🇺🇸'),
    _AppLanguage('es', 'Español', '🇪🇸'),
    _AppLanguage('fil', 'Filipino', '🇵🇭'),
    _AppLanguage('fr', 'Français', '🇫🇷'),
    _AppLanguage('hi', 'हिन्दी', '🇮🇳'),
    _AppLanguage('id', 'Bahasa Indonesia', '🇮🇩'),
    _AppLanguage('it', 'Italiano', '🇮🇹'),
    _AppLanguage('ja', '日本語', '🇯🇵'),
    _AppLanguage('jv', 'Basa Jawa', '🇮🇩'),
    _AppLanguage('ko', '한국어', '🇰🇷'),
    _AppLanguage('ml', 'മലയാളം', '🇮🇳'),
    _AppLanguage('pa', 'ਪੰਜਾਬੀ', '🇮🇳'),
    _AppLanguage('pl', 'Polski', '🇵🇱'),
    _AppLanguage('pt', 'Português', '🇧🇷'),
    _AppLanguage('ru', 'Русский', '🇷🇺'),
    _AppLanguage('ta', 'தமிழ்', '🇮🇳'),
    _AppLanguage('tr', 'Türkçe', '🇹🇷'),
    _AppLanguage('ur', 'اردو', '🇵🇰'),
    _AppLanguage('vi', 'Tiếng Việt', '🇻🇳'),
    _AppLanguage('zh', '中文', '🇨🇳'),
  ];

  Future<void> _showLanguagePicker(
    BuildContext context,
    WidgetRef ref,
    Locale currentLocale,
    AppLocalizations l10n,
  ) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final colors = Theme.of(dialogContext).colorScheme;
        return Dialog(
          child: SizedBox(
            width: 520,
            height: MediaQuery.sizeOf(dialogContext).height * 0.7,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.selectLanguage,
                          style: Theme.of(dialogContext).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.close,
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: GridView.builder(
                      itemCount: _languages.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1.05,
                          ),
                      itemBuilder: (context, index) {
                        final language = _languages[index];
                        final isSelected =
                            language.code == currentLocale.languageCode;
                        return Material(
                          color: isSelected
                              ? colors.primaryContainer
                              : colors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              ref
                                  .read(localeProvider.notifier)
                                  .setLocale(Locale(language.code));
                              Navigator.of(dialogContext).pop();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isSelected
                                      ? colors.primary
                                      : colors.outlineVariant,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    language.flag,
                                    style: const TextStyle(fontSize: 28),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    language.name,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: isSelected
                                          ? colors.onPrimaryContainer
                                          : colors.onSurface,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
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

  Widget _buildBrandHeader(
    BuildContext context,
    WidgetRef ref, {
    bool isSide = false,
  }) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final currentLocale = ref.watch(localeProvider);
    final selectedLanguage = _languages.firstWhere(
      (language) => language.code == currentLocale.languageCode,
      orElse: () => _languages.firstWhere((language) => language.code == 'en'),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          OutlinedButton.icon(
            onPressed: () =>
                _showLanguagePicker(context, ref, currentLocale, l10n),
            icon: Text(selectedLanguage.flag),
            label: Text(selectedLanguage.name),
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.onSurface,
              side: BorderSide(color: colors.outlineVariant),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
          ),
          SizedBox(height: isSide ? 28 : 14),
          Icon(
            Icons.calculate_rounded,
            size: isSide ? 72 : 48,
            color: colors.primary,
          ),
          const SizedBox(height: 6),
          Text(
            l10n.appTitle,
            style:
                (isSide
                        ? Theme.of(context).textTheme.displayMedium
                        : Theme.of(context).textTheme.headlineMedium)
                    ?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: colors.primary,
                    ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return SignInScreen(
      providers: [
        EmailAuthProvider(),
        GoogleProvider(clientId: googleWebClientId),
      ],
      actions: [
        AuthStateChangeAction<SignedIn>((context, state) {
          context.go('/difficulty');
        }),
        AuthStateChangeAction<UserCreated>((context, state) {
          context.go('/difficulty');
        }),
      ],
      // Exibido em telas estreitas (< 800px)
      headerMaxExtent: 250,
      headerBuilder: (context, constraints, shrinkOffset) {
        return _buildBrandHeader(context, ref, isSide: false);
      },
      // Exibido em telas largas / Web (>= 800px)
      sideBuilder: (context, constraints) {
        return Container(
          color: colors.surfaceContainerLow,
          child: Center(child: _buildBrandHeader(context, ref, isSide: true)),
        );
      },
      footerBuilder: (context, action) {
        return Padding(
          padding: const EdgeInsets.only(top: 24),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.groupMembersTitle,
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  '• Felipe Pregnolatto Melo',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.copyrightNotice,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 6),
                Center(
                  child: Text(
                    l10n.betaVersion,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AppLanguage {
  const _AppLanguage(this.code, this.name, this.flag);

  final String code;
  final String name;
  final String flag;
}
