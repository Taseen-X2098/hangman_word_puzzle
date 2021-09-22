import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/utility/helpers.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onError(BlocBase bloc, Object error, StackTrace stacktrace) {
    log('$bloc $error $stacktrace');
    super.onError(bloc, error, stacktrace);
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    log(change);
  }

}
