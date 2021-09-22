part of 'action_cubit.dart';

enum ActionStateType {
  resting,
  onGoing,
  levelSuccess,
  levelFailed,
  gameOver,
}

const initialChances = 7;
const initialLives = 6;

class ActionState extends Equatable {
  final ActionStateType type;
  final bool isMultiplayer;
  final Word word;
  final int chancesLeft;
  final int livesLeft;
  final int score;
  final int highScore;
  final int levelPassed;
  final List<Word> usedWords;
  final List<String> usedInCorrectCharacters;
  final List<String> usedCorrectCharacters;

  const ActionState({
    this.type = ActionStateType.resting,
    this.isMultiplayer = false,
    required this.word,
    this.score = 0,
    this.highScore = 0,
    this.levelPassed = 0,
    this.usedWords = const [],
    this.usedCorrectCharacters = const [],
    this.usedInCorrectCharacters = const [],
    this.chancesLeft = initialChances,
    this.livesLeft = initialLives,
  });

  @override
  List<Object> get props => [
        type,
        isMultiplayer,
        word,
        score,
        highScore,
        levelPassed,
        usedWords,
        usedCorrectCharacters,
        usedInCorrectCharacters,
        chancesLeft,
        livesLeft,
      ];

  ActionState copyWith({
    ActionStateType? type,
    bool? isMultiplayer,
    Word? word,
    int? chancesLeft,
    int? livesLeft,
    int? score,
    int? highScore,
    int? levelPassed,
    List<Word>? usedWords,
    List<String>? usedInCorrectCharacters,
    List<String>? usedCorrectCharacters,
  }) {
    return ActionState(
      type: type ?? this.type,
      isMultiplayer: isMultiplayer ?? this.isMultiplayer,
      word: word ?? this.word,
      chancesLeft: chancesLeft ?? this.chancesLeft,
      livesLeft: livesLeft ?? this.livesLeft,
      score: score ?? this.score,
      highScore: highScore ?? this.highScore,
      levelPassed: levelPassed ?? this.levelPassed,
      usedWords: usedWords ?? this.usedWords,
      usedInCorrectCharacters: usedInCorrectCharacters ?? this.usedInCorrectCharacters,
      usedCorrectCharacters: usedCorrectCharacters ?? this.usedCorrectCharacters,
    );
  }
}
