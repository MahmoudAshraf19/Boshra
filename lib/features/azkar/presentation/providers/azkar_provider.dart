import '../../../../core/utils/app_logger.dart';
import 'package:flutter/material.dart';
import '../../data/models/azkar_model.dart';
import '../../data/repositories/azkar_repository.dart';

class AzkarProvider extends ChangeNotifier {
  final AzkarRepository _repository;
  
  AzkarProvider({AzkarRepository? repository}) 
      : _repository = repository ?? AzkarRepository();

  Map<String, List<AzkarModel>> _groupedAzkar = {};
  Map<String, List<AzkarModel>> get groupedAzkar => _groupedAzkar;

  String? _loadedLanguageCode;
  String? get loadedLanguageCode => _loadedLanguageCode;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  /// Loads Azkar based on the current app language.
  Future<void> loadAzkar(BuildContext context) async {
    final languageCode = Localizations.localeOf(context).languageCode;
    await loadAzkarForLanguage(languageCode);
  }

  /// Loads or reloads Azkar for a specific [languageCode] (called on startup and language switch).
  Future<void> loadAzkarForLanguage(String languageCode, {bool force = false}) async {
    if (!force &&
        _loadedLanguageCode == languageCode &&
        _groupedAzkar.isNotEmpty) {
      return;
    }
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _groupedAzkar = await _repository.getGroupedAzkar(languageCode);
      _loadedLanguageCode = languageCode;
    } catch (e) {
      _error = 'Failed to load Azkar: $e';
      appLog(_error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
