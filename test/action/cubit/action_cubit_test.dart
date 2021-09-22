import 'package:flutter_test/flutter_test.dart';
import 'package:hangman_word_game/action/cubit/action_cubit.dart';
import 'package:hangman_word_game/learned_words/cubit/learned_cubit.dart';
import 'package:hangman_word_game/settings/cubit/settings_cubit.dart';
import 'package:hangman_word_game/utility/word_generator.dart';

_HasSameType hasSameType(dynamic matcher) => _HasSameType(matcher);

class _HasSameType extends CustomMatcher {
  _HasSameType(matcher) : super('ActionState with type that is', 'type', matcher);
  @override
  Object? featureValueOf(actual) => (actual as ActionState).type;
}

void main() {
  group('ActionCubit', () {
    final cubit = ActionCubit(word: generateWord(), learnedCubit: LearnedCubit(), settingsCubit: SettingsCubit());
    final word = Word(text: 'MANGO', category: WordCategory.fruits);

    test('Game Start', () {
      cubit.startGame(word: word);
      expect(cubit.state, ActionState(word: word, type: ActionStateType.onGoing));
    });

    test('Wrong answer response', () {
      cubit.addCharacter('H');
      expect(
        cubit.state,
        ActionState(
          word: word,
          type: ActionStateType.onGoing,
          usedInCorrectCharacters: ['H'],
          chancesLeft: initialChances - 1,
        ),
      );
    });

    test('Correct answer response', () {
      cubit.addCharacter("M");
      expect(
        cubit.state,
        ActionState(
          word: word,
          type: ActionStateType.onGoing,
          usedInCorrectCharacters: ['H'],
          usedCorrectCharacters: ['M'],
          chancesLeft: initialChances - 1,
        ),
      );
    });

    test('Level Success', () {
      cubit.addCharacter("A");
      cubit.addCharacter("N");
      cubit.addCharacter("O");
      cubit.addCharacter("G");

      expect(
        cubit.state,
        ActionState(
          word: word,
          type: ActionStateType.levelSuccess,
          usedInCorrectCharacters: ['H'],
          usedCorrectCharacters: ['M', "A", "N", "O", "G"],
          chancesLeft: initialChances - 1,
          score: 1,
          highScore: 1,
        ),
      );
    });

    test('Next Level starts after success', () {
      cubit.gotoNextLevel(word: word);

      expect(
        cubit.state,
        ActionState(
          word: word,
          type: ActionStateType.onGoing,
          chancesLeft: initialChances,
          score: 1,
          highScore: 1,
        ),
      );
    });

    test('Level Failed', () {
      cubit.addCharacter("Q");
      cubit.addCharacter("W");
      cubit.addCharacter("E");
      cubit.addCharacter("R");
      cubit.addCharacter("T");
      cubit.addCharacter("U");

      expect(
        cubit.state,
        ActionState(
          word: word,
          type: ActionStateType.levelFailed,
          usedInCorrectCharacters: ['Q', 'W', 'E', 'R', 'T'],
          chancesLeft: 0,
          livesLeft: initialLives - 1,
          score: 1,
          highScore: 1,
        ),
      );
    });

    test('Next Level starts after failure', () {
      cubit.gotoNextLevel(word: word);

      expect(
        cubit.state,
        ActionState(
          word: word,
          type: ActionStateType.onGoing,
          chancesLeft: initialChances,
          livesLeft: initialLives - 1,
          score: 1,
          highScore: 1,
        ),
      );
    });

    test('Game Ends when all lives finished', () {
      for (var i = 0; i < 5; i++) {
        cubit.addCharacter("Q");
        cubit.addCharacter("W");
        cubit.addCharacter("E");
        cubit.addCharacter("R");
        cubit.addCharacter("T");
        cubit.addCharacter("U");
        if(i < 4) cubit.gotoNextLevel(word: word);
      }

      expect(
        cubit.state,
        ActionState(
          word: word,
          type: ActionStateType.gameOver,
          chancesLeft: 0,
          livesLeft: 0,
          score: 1,
          highScore: 1,
        ),
      );
    });
  });
}
