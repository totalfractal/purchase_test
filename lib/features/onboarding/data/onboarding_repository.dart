import '../../../core/constants/app_constants.dart';
import '../../../core/utils/shared_prefs_helper.dart';

class OnboardingRepository {
  const OnboardingRepository(this._prefs);

  final SharedPrefsHelper _prefs;

  bool isComplete() => _prefs.getBool(AppPrefsKeys.onboardingComplete);

  Future<void> markComplete() =>
      _prefs.setBool(AppPrefsKeys.onboardingComplete, value: true);
}
