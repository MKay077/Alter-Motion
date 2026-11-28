import 'package:shared_preferences/shared_preferences.dart';
import 'terms.dart';

/// Persists Terms acceptance. Nothing here touches project data.
class SettingsStore {
  static const _kTerms = 'accepted_terms_version';
  static const _kTermsAt = 'accepted_terms_at';
  static const _kDisclaimer = 'disclaimer_ack_version';

  final SharedPreferences _p;
  SettingsStore(this._p);

  static Future<SettingsStore> open() async => SettingsStore(await SharedPreferences.getInstance());

  bool get termsAccepted => _p.getString(_kTerms) == termsVersion;
  bool get disclaimerAcknowledged => _p.getString(_kDisclaimer) == termsVersion;
  String? get acceptedAt => _p.getString(_kTermsAt);

  Future<void> acceptTerms() async {
    await _p.setString(_kTerms, termsVersion);
    await _p.setString(_kTermsAt, DateTime.now().toUtc().toIso8601String());
    // A new terms version shows the disclaimer again after acceptance.
    await _p.remove(_kDisclaimer);
  }

  Future<void> acknowledgeDisclaimer() => _p.setString(_kDisclaimer, termsVersion);
}
