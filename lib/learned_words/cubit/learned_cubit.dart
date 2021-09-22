import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/utility/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'learned_state.dart';

class LearnedCubit extends Cubit<LearnedState> {
  late final SharedPreferences _prefs;
  LearnedCubit() : super(const LearnedState()) {
    SharedPreferences.getInstance().then((prefs) {
      _prefs = prefs;
      emit(LearnedState(_prefs.getStringList(learnedKey) ?? []));
    });
  }

  void addWord(String word) {
    if (!state.words.contains(word)) {
      emit(LearnedState([word, ...state.words]));
      _prefs.setStringList(learnedKey, state.words);
    }
  }

  void deleteWordAt(int index) {
    emit(LearnedState(List.of(state.words)..removeAt(index)));
    _prefs.setStringList(learnedKey, state.words);
  }
}
