import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/base/base.dart';
import 'package:hangman_word_game/learned_words/cubit/learned_cubit.dart';
import 'package:hangman_word_game/settings/cubit/settings_cubit.dart';
import 'package:hangman_word_game/utility/utility.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'action_state.dart';

class ActionCubit extends Cubit<ActionState> {
  final SettingsCubit settingsCubit;
  final LearnedCubit learnedCubit;
  AdCubit? _adCubit;

  final _preferencesFuture = SharedPreferences.getInstance();

  bool get shouldEmitSuccess {
    bool returnValue = true;
    for (final char in state.word.text.split('')) {
      if (!state.usedCorrectCharacters.contains(char)) {
        returnValue = false;
        break;
      }
    }
    return returnValue;
  }

  // ignore: avoid_setters_without_getters
  set adCubit(AdCubit value) => _adCubit = value;

  ActionCubit({
    required Word word,
    required this.learnedCubit,
    required this.settingsCubit,
  }) : super(ActionState(word: word)) {
    _preferencesFuture.then((_preferences) {
      emit(state.copyWith(highScore: _preferences.getInt(highScoreKey) ?? 0));
    });
    startGame();
  }

  void startGame({Word? word}) {
    if (word is Word) {
      emit(
        ActionState(
          word: word,
          isMultiplayer: true,
          type: ActionStateType.onGoing,
          highScore: state.highScore,
        ),
      );
    } else {
      final word = generateWord();
      emit(
        ActionState(
          word: word,
          type: ActionStateType.onGoing,
          highScore: state.highScore,
          usedWords: [word],
        ),
      );
    }
  }

  void gotoNextLevel({Word? word}) {

    for (var i = 0; i < 10; i++) {
      // ignore: parameter_assignments
      word = generateWord();
      if (!state.usedWords.contains(word)) break;
    }
    
    int levelPassed = state.levelPassed + 1;
    if (levelPassed == 4) {
      _adCubit?.showInterstitialAd();
      levelPassed = 0;
    }

    emit(
      state.copyWith(
        word: word,
        type: ActionStateType.onGoing,
        chancesLeft: initialChances,
        levelPassed: levelPassed,
        usedCorrectCharacters: [],
        usedInCorrectCharacters: [],
      ),
    );
  }

  bool addCharacter(String character) {
    if (state.usedCorrectCharacters.contains(character)) return false;
    if (state.usedInCorrectCharacters.contains(character)) return false;

    if (state.word.text.contains(character)) {
      _handleCorrectCharacter(character);
      return true;
    } else {
      _handleInCorrectCharacter(character);
      return false;
    }
  }

  void emitResting() {
    emit(
      ActionState(word: generateWord(), highScore: state.highScore),
    );
  }

  void _handleCorrectCharacter(String character) {
    _emitCharacterCorrect(character);
    if (shouldEmitSuccess) _emitLevelSuccess();
  }

  void _emitCharacterCorrect(String character) {
    emit(
      state.copyWith(
        type: ActionStateType.onGoing,
        usedCorrectCharacters: List.of(state.usedCorrectCharacters)..add(character),
      ),
    );
  }

  void _emitLevelSuccess() {
    final newScore = state.score + 1;
    if (newScore > state.highScore && !state.isMultiplayer) {
      _preferencesFuture.then((_prefs) => _prefs.setInt(highScoreKey, state.score));
    }
    final usedWords =
        (!state.isMultiplayer) ? (List.of(state.usedWords)..add(state.word)) : state.usedWords;

    if (state.usedWords.length == 10) usedWords.removeAt(0);

    emit(
      state.copyWith(
        type: ActionStateType.levelSuccess,
        score: newScore,
        highScore:
            (!state.isMultiplayer) ? max(state.score + 1, state.highScore) : state.highScore,
        usedWords: usedWords,
      ),
    );
    if (settingsCubit.state.learnFrom2players || !state.isMultiplayer) {
      learnedCubit.addWord(state.word.text);
    }
  }

  void _handleInCorrectCharacter(String character) {
    if (state.chancesLeft > 1) {
      _emitCharacterInCorrect(character);
    } else {
      if (state.livesLeft == 1) {
        _emitGameOver();
      } else {
        _emitLevelFailed();
      }
    }
  }

  void _emitCharacterInCorrect(String character) {
    emit(
      state.copyWith(
        type: ActionStateType.onGoing,
        usedInCorrectCharacters: List.of(state.usedInCorrectCharacters)..add(character),
        chancesLeft: state.chancesLeft - 1,
      ),
    );
  }

  void _emitLevelFailed() {
    emit(
      state.copyWith(
        type: ActionStateType.levelFailed,
        livesLeft: state.livesLeft - 1,
        chancesLeft: 0,
      ),
    );
    if (settingsCubit.state.learnFrom2players || !state.isMultiplayer) {
      learnedCubit.addWord(state.word.text);
    }
  }

  void _emitGameOver() {
    emit(
      ActionState(
        word: state.word,
        type: ActionStateType.gameOver,
        livesLeft: 0,
        chancesLeft: 0,
        score: state.score,
        highScore: state.highScore,
      ),
    );
  }
}
