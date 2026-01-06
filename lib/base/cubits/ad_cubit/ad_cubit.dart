import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/base/cubits/network_cubit.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';
import 'package:hangman_word_game/utility/helpers.dart';

part 'ad_state.dart';

class AdCubit extends Cubit<AdState> {
  bool _connected = false;
  final SoundCubit soundCubit;
  final ActionCubit actionCubit;
  late final StreamSubscription<NetworkState> netWorkStreamSubscription;

  AdCubit({
    required this.actionCubit,
    required this.soundCubit,
    required Stream<NetworkState> netWorkStream,
  }) : super(const AdState.inProgress()) {
    actionCubit.adCubit = this;
    initialize();
    netWorkStreamSubscription = netWorkStream.listen((networkState) {
      // ignore: missing_enum_constant_in_switch
      switch (networkState) {
        case NetworkState.connected:
          if (state.type == AdStateType.failed) initialize();
          _connected = true;
          break;
        case NetworkState.disconnected:
          _connected = false;
          break;
      }
    });
  }

  void initialize() {
    MobileAds.instance.initialize().then((status) {
      emit(const AdState.loaded());
      // ignore: invalid_return_type_for_catch_error
    }).catchError((_) => emit(const AdState.failed()));
  }

  final String bannerAdUnitId = kReleaseMode
      ? 'ca-app-pub-9288644071613754/3797317850'
      : 'ca-app-pub-3940256099942544/6300978111';

  BannerAd getBannerAdWidget() {
    return BannerAd(
      size: AdSize.banner,
      adUnitId: bannerAdUnitId,
      listener: bannerListener,
      request: const AdRequest(),
    );
  }

  BannerAdListener get bannerListener {
    return BannerAdListener(
      onAdLoaded: (ad) {
        log('banner loaded');
        emit(state.copyWith(bannerAdState: AdUnitState.loaded));
      },
      onAdFailedToLoad: (ad, error) {
        ad.dispose();
        emit(state.copyWith(bannerAdState: AdUnitState.failed));
        log('Ad failed to load: $error');
      },
      onAdOpened: (ad) => log('Ad opened.'),
      onAdClosed: (ad) => log('Ad closed.'),
      onAdImpression: (ad) => log('Ad impression.'),
    );
  }

  final String interstitialAdUnitId = kReleaseMode
      ? 'ca-app-pub-9288644071613754/3414174471'
      : 'ca-app-pub-3940256099942544/1033173712';

  void showInterstitialAd() {
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          setInterstitialAdListener(ad);
          ad.show();
        },
        onAdFailedToLoad: (LoadAdError error) => log('Intad failed: $error'),
      ),
    );
  }

  void setInterstitialAdListener(InterstitialAd interstitialAd) {
    interstitialAd.fullScreenContentCallback = FullScreenContentCallback(
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        log('$ad failed: $error');
        ad.dispose();
      },
    );
  }

  final String rewardedAdUnitId = kReleaseMode
      ? 'ca-app-pub-9288644071613754/1350283762'
      : 'ca-app-pub-3940256099942544/5224354917';

  RewardedAd? _rewardedAd;
  Future<void> showRewardedAd() async {
    if (_connected) {
      await loadRewardedAd();
    } else {
      Fluttertoast.showToast(msg: 'turn on internet to continue');
    }
  }

  void rewardUser(ad, reward) {
    final state = actionCubit.state;
    for (final char in state.word.text.split('')) {
      if (!state.usedCorrectCharacters.contains(char)) {
        actionCubit.addCharacter(char);
        soundCubit.playCorrect();
        break;
      }
    }
  }

  Future<void> loadRewardedAd() async {
    await RewardedAd.load(
      adUnitId: rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          _rewardedAd = ad;
          setRewardedListener();
          ad.show(onUserEarnedReward: rewardUser);
          log('$ad loaded.');
        },
        onAdFailedToLoad: (LoadAdError error) => log('RewardedAd failed: $error'),
      ),
    );
  }

  void setRewardedListener() {
    _rewardedAd?.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (RewardedAd ad) => log('$ad showed.'),
      onAdDismissedFullScreenContent: (RewardedAd ad) {
        log('$ad dismissed.');
        ad.dispose();
      },
      onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
        log('$ad failed: $error');
        ad.dispose();
      },
      onAdImpression: (RewardedAd ad) => log('$ad impression occurred.'),
    );
  }

  @override
  Future<void> close() async {
    netWorkStreamSubscription.cancel();
    super.close();
  }
}
