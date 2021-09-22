import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/utility/utility.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  late final SharedPreferences _preferences;
  SettingsCubit() : super(const SettingsState(learnFrom2players: false)) {
    SharedPreferences.getInstance().then((value) {
      _preferences = value;
      emit(
        SettingsState(learnFrom2players: _preferences.getBool(learnFrom2PlayersKey) ?? false),
      );
    });
  }

  void setSettings({required bool shouldLearnFrom2players}) {
    emit(
      SettingsState(learnFrom2players: shouldLearnFrom2players),
    );
    _preferences.setBool(learnFrom2PlayersKey, shouldLearnFrom2players);
  }
}
