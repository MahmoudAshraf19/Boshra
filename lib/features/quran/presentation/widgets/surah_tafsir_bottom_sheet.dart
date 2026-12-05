import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../core/services/tafsir_api_service.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/quran_models.dart';
import '../../data/repositories/quran_repository.dart';

class SurahTafsirBottomSheet extends StatefulWidget {
  final int surahNumber;
  final String surahName;
  final String locale;
  final TafsirApiService? tafsirService;
  final QuranRepository? quranRepository;

  const SurahTafsirBottomSheet({
    super.key,
    required this.surahNumber,
    required this.surahName,
    required this.locale,
    this.tafsirService,
    this.quranRepository,
  });

  @override
  State<SurahTafsirBottomSheet> createState() => _SurahTafsirBottomSheetState();
}

class _SurahTafsirBottomSheetState extends State<SurahTafsirBottomSheet> {
  late final TafsirApiService _tafsirApiService =
      widget.tafsirService ?? TafsirApiService();
  late final QuranRepository _quranRepository =
      widget.quranRepository ?? QuranRepository();

  bool _isLoading = true;
  SurahModel? _surahModel;
  SurahTafsirResult? _result;
  bool _hasError = false;

  late List<TafsirEditionInfo> _availableTafsirs;
  int _selectedTafsirIndex = 0;

  int _requestId = 0;
  CancelToken? _cancelToken;

  @override
  void initState() {
    super.initState();
    _availableTafsirs = TafsirApiService.editionsForLocale(
      widget.locale,
      surahOnly: true,
    );
    _loadSurahAndTafsir();
  }

  @override
  void dispose() {
    _cancelToken?.cancel('SurahTafsirBottomSheet disposed');
    super.dispose();
  }

  Future<void> _loadSurahAndTafsir({bool forceRefresh = false}) async {
    final reqId = ++_requestId;
    _cancelToken?.cancel('Superseded by request #$reqId');
    final token = CancelToken();
    _cancelToken = token;

    setState(() {
      _isLoading = true;
      _hasError = false;
      if (!forceRefresh) _result = null;
    });

    final selected = _availableTafsirs[_selectedTafsirIndex];
    final surah = _surahModel ??
        await _quranRepository.getSurah(widget.surahNumber, useUthmani: true);
    if (!mounted || reqId != _requestId) return;

    if (surah == null) {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
      return;
    }

    final res = await _tafsirApiService.fetchSurahTafsir(
      surahNumber: widget.surahNumber,
      edition: selected,
      locale: widget.locale,
      expectedAyahCount: surah.ayahs.length,
      forceRefresh: forceRefresh,
      cancelToken: token,
    );

    if (!mounted || reqId != _requestId) return;

    setState(() {
      _surahModel = surah;
      _result = res;
      _hasError = res == null || res.ayahs.length != surah.ayahs.length;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final selected = _availableTafsirs[_selectedTafsirIndex];

    return DraggableScrollableSheet(
      initialChildSize: 0.95,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.only(top: 20, bottom: 12),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Drag Handle
                    Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Text(
                      '${l10n.tafsirOption} - ${widget.surahName}',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                        fontFamily: 'AmiriQuran',
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${selected.isTranslation ? l10n.tafsirTypeTranslation : l10n.tafsirTypeExegesis} • ${selected.author}${_result?.fromCache == true ? ' • ${l10n.tafsirCachedOffline}' : ''}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Tafsir Selection Chips
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _availableTafsirs.length,
                        itemBuilder: (context, index) {
                          final tafsir = _availableTafsirs[index];
                          final isSelected = index == _selectedTafsirIndex;

                          return Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: ChoiceChip(
                              label: Text(tafsir.displayName),
                              selected: isSelected,
                              onSelected: (isNowSelected) {
                                if (isNowSelected && !isSelected) {
                                  setState(() {
                                    _selectedTafsirIndex = index;
                                  });
                                  _loadSurahAndTafsir();
                                }
                              },
                              selectedColor: colorScheme.primary,
                              labelStyle: TextStyle(
                                color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Body
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : (_hasError || _surahModel == null || _result == null)
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.cloud_off_rounded, size: 42, color: colorScheme.error),
                                  const SizedBox(height: 12),
                                  Text(
                                    l10n.tafsirLoadError,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: colorScheme.error, height: 1.5),
                                  ),
                                  const SizedBox(height: 16),
                                  FilledButton.tonalIcon(
                                    onPressed: () => _loadSurahAndTafsir(forceRefresh: true),
                                    icon: const Icon(Icons.refresh_rounded, size: 18),
                                    label: Text(l10n.tafsirRetry),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            controller: scrollController,
                            padding: const EdgeInsets.all(24),
                            itemCount: _surahModel!.ayahs.length,
                            separatorBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              child: Divider(color: colorScheme.primary.withValues(alpha: 0.2)),
                            ),
                            itemBuilder: (context, index) {
                              final ayah = _surahModel!.ayahs[index];
                              final tafsir = _result!.ayahs[index];

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Ayah Text
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: colorScheme.primary.withValues(alpha: 0.2),
                                      ),
                                    ),
                                    child: Text(
                                      '${ayah.text} ﴿${ayah.numberInSurah}﴾',
                                      textAlign: TextAlign.center,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                        fontFamily: 'AmiriQuran',
                                        fontSize: 26,
                                        height: 1.8,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  // Tafsir Text
                                  Text(
                                    tafsir,
                                    textAlign: TextAlign.justify,
                                    textDirection: AppLocaleUtils.textDirectionOf(widget.locale),
                                    style: TextStyle(
                                      fontFamily: 'IBMPlexSansArabic',
                                      fontSize: 18,
                                      height: 1.6,
                                      color: colorScheme.onSurface.withValues(alpha: 0.9),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
