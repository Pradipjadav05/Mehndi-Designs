import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdService {
  AdService();

  DateTime? _lastInterstitialTime;
  static const _adFrequencyCap = Duration(seconds: 60);

  String get bannerAdUnitId {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'ca-app-pub-3940256099942544/6300978111';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'ca-app-pub-3940256099942544/2934735716';
    }
    return '';
  }

  String get interstitialAdUnitId {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'ca-app-pub-3940256099942544/1033173712';
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'ca-app-pub-3940256099942544/4411468910';
    }
    return '';
  }

  /// Show an Interstitial Ad if the frequency cap duration has passed since last shown.
  void showInterstitialAd({required VoidCallback onDismissed}) {
    final now = DateTime.now();
    if (_lastInterstitialTime != null &&
        now.difference(_lastInterstitialTime!) < _adFrequencyCap) {
      debugPrint('AdMob: Interstitial frequency cap active. Skipping ad.');
      onDismissed();
      return;
    }

    debugPrint('AdMob: Loading Interstitial Ad...');
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('AdMob: Interstitial Ad loaded successfully.');
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              debugPrint('AdMob: Interstitial Ad dismissed.');
              ad.dispose();
              _lastInterstitialTime = DateTime.now();
              onDismissed();
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              debugPrint('AdMob: Failed to show interstitial: $error');
              ad.dispose();
              onDismissed();
            },
          );
          ad.show();
        },
        onAdFailedToLoad: (error) {
          debugPrint('AdMob: Interstitial Ad failed to load: $error');
          onDismissed();
        },
      ),
    );
  }
}
