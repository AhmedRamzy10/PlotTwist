import 'package:material_ui/material_ui.dart';

import '/services/storage_service.dart';

class LocaleProvider extends ChangeNotifier {
  final StorageService _storage;

  LocaleProvider(this._storage);

  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool get isArabic => _locale.languageCode == 'ar';

  Future<void> initialize() async {
    final savedLanguage = _storage.getLanguage();

    _locale = Locale(savedLanguage);

    notifyListeners();
  }

  Future<void> changeLanguage(String languageCode) async {
    if (_locale.languageCode == languageCode) return;

    _locale = Locale(languageCode);

    await _storage.saveLanguage(languageCode);

    notifyListeners();
  }
}
