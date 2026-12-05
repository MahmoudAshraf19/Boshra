import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../core/services/tafsir_api_service.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/quran_models.dart';

class TafsirBottomSheet extends StatefulWidget {
  final AyahModel ayah;
  final SurahModel surah;
  final String locale;
  final TafsirApiService? tafsirService;

  const TafsirBottomSheet({
    super.key,
    required this.ayah,
    required this.surah,
    required this.locale,
    this.tafsirService,
  });

  @override
  State<TafsirBottomSheet> createState() => _TafsirBottomSheetState();
}

class _TafsirBottomSheetState extends State<TafsirBottomSheet> {
  late final TafsirApiService _service = widget.tafsirService ?? TafsirApiService();
  late List<TafsirEditionInfo> _availableTafsirs;
  int _selectedTafsirIndex = 0;
  TafsirResult? _result;
  bool _isLoading = true;
  bool _hasError = false;

  int _requestId = 0;
  CancelToken? _cancelToken;

  @override
  void initState() {
    super.initState();
    _availableTafsirs = TafsirApiService.editionsForLocale(
      widget.locale,
      includeUmmahExclusive: _service.hasUmmahApiKey,
    );
    _loadTafsir();
  }

  @override
  void dispose() {
    _cancelToken?.cancel('TafsirBottomSheet disposed');
    super.dispose();
  }

  Future<void> _loadTafsir({bool forceRefresh = false}) async {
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
    final res = await _service.fetchAyahTafsir(
      surahNumber: widget.surah.number,
      ayahNumberInSurah: widget.ayah.numberInSurah,
      edition: selected,
      locale: widget.locale,
      forceRefresh: forceRefresh,
      cancelToken: token,
    );

    if (!mounted || reqId != _requestId) return;

    setState(() {
      _result = res;
      _hasError = res == null;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final selected = _availableTafsirs[_selectedTafsirIndex];

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // Drag Handle
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 12),
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              // Header title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.tafsirOption,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: cs.onSurface,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                      color: cs.onSurfaceVariant,
                    ),
                  ],
                ),
              ),

              // Tafsir / Translation Selection Chips
              SizedBox(
                height: 50,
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
                            _loadTafsir();
                          }
                        },
                        selectedColor: cs.primary,
                        labelStyle: TextStyle(
                          color: isSelected ? cs.onPrimary : cs.onSurface,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const Divider(),

              // Scrollable Content
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Original Ayah
                    Text(
                      '${widget.ayah.text} ﴿${widget.ayah.numberInSurah}﴾',
                      textAlign: TextAlign.justify,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontFamily: 'AmiriQuran',
                        fontSize: 26,
                        height: 1.8,
                        color: cs.onSurface,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Selected Tafsir / Translation Header + Attribution
                    Text(
                      selected.displayName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: cs.primary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _MetaPill(
                          label: selected.isTranslation
                              ? l10n.tafsirTypeTranslation
                              : l10n.tafsirTypeExegesis,
                          color: cs.primary,
                        ),
                        if (_result?.fromCache == true)
                          _MetaPill(
                            label: l10n.tafsirCachedOffline,
                            icon: Icons.offline_pin_outlined,
                            color: cs.secondary,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.tafsirSourceLabel(selected.author),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: cs.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Tafsir Content, Loader, or Error + Retry
                    if (_isLoading)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32.0),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (_hasError || _result == null)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.cloud_off_rounded, size: 36, color: cs.error),
                              const SizedBox(height: 10),
                              Text(
                                l10n.tafsirLoadError,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: cs.error, height: 1.5),
                              ),
                              const SizedBox(height: 14),
                              FilledButton.tonalIcon(
                                onPressed: () => _loadTafsir(forceRefresh: true),
                                icon: const Icon(Icons.refresh_rounded, size: 18),
                                label: Text(l10n.tafsirRetry),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      Text(
                        _result!.text,
                        textAlign: TextAlign.justify,
                        textDirection: AppLocaleUtils.textDirectionOf(widget.locale),
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.6,
                          color: cs.onSurface.withValues(alpha: 0.85),
                        ),
                      ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetaPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color color;

  const _MetaPill({required this.label, this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
