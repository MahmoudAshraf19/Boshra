import '../models/radio_model.dart';
import '../../../../core/services/radio_api_service.dart';

class RadioRepository {
  final RadioApiService _apiService;

  RadioRepository({RadioApiService? apiService})
      : _apiService = apiService ?? RadioApiService();

  /// Instant, offline station list (bundled + last saved merge). May be empty if both are missing.
  Future<List<RadioModel>> loadLocal() => _apiService.loadLocal();

  /// Remote list merged on top of [current]; null when the network sources all failed.
  Future<List<RadioModel>?> fetchMerged(List<RadioModel> current, {String language = 'ar'}) =>
      _apiService.fetchMerged(current, language: language);

  /// Local list, refreshed from the network when possible.
  Future<List<RadioModel>> getRadios({String language = 'ar'}) async {
    return await _apiService.getRadios(language: language);
  }
}
