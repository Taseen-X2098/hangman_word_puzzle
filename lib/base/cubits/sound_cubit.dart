import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/utility/keys.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SoundCubit extends Cubit<bool> {
  late final SharedPreferences _prefs;
  final _clickPlayer = AudioPlayer();
  final _correctPlayer = AudioPlayer();
  final _inCorrectPlayer = AudioPlayer();
  final _successPlayer = AudioPlayer();
  final _failurePlayer = AudioPlayer();

  SoundCubit() : super(false) {
    SharedPreferences.getInstance().then((value) {
      _prefs = value;
      emit(_prefs.getBool(soundsKey) ?? true);
    });
  }

  void setSound({required bool on}) {
    emit(on);
    _prefs.setBool(soundsKey, on);
  }

  Future<void> playClick() async {
    if (!state) return;
    await _clickPlayer.setAsset('assets/sounds/click.wav');
    _clickPlayer.play();
  }

  Future<void> playCorrect() async {
    if (!state) return;
    await _correctPlayer.setAsset('assets/sounds/correct.mp3');
    await _correctPlayer.setVolume(.5);
    _correctPlayer.play();
  }

  Future<void> playInCorrect() async {
    if (!state) return;
    await _inCorrectPlayer.setAsset('assets/sounds/incorrect.wav');
    _inCorrectPlayer.play();
  }

  Future<void> playSuccess() async {
    if (!state) return;
    await _successPlayer.setAsset('assets/sounds/success.mp3');
    _successPlayer.play();
  }

  Future<void> playFailure() async {
    if (!state) return;
    await _failurePlayer.setAsset('assets/sounds/failure.wav');
    _failurePlayer.play();
  }
}
