import '../../../core/constants/app_constants.dart';
import '../../../core/utils/shared_prefs_helper.dart';

class PaywallRepository {
  const PaywallRepository(this._prefs);

  final SharedPrefsHelper _prefs;

  bool hasPurchased() => _prefs.getBool(AppPrefsKeys.hasPurchased);

  Future<void> markPurchased() =>
      _prefs.setBool(AppPrefsKeys.hasPurchased, value: true);
}
