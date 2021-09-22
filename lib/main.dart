import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/app.dart';
import 'package:hangman_word_game/base/base.dart';
import 'package:hangman_word_game/learned_words/learned_words.dart';
import 'package:hangman_word_game/settings/settings.dart';
import 'package:hangman_word_game/utility/utility.dart';

void main() {
  if (!kReleaseMode) Bloc.observer = AppBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NetworkCubit()),
        BlocProvider(create: (_) => LearnedCubit()),
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(create: (_) => MultiplayerCubit()),
        BlocProvider(create: (_) => SoundCubit(), lazy: false),
        BlocProvider(
          create: (context) => ActionCubit(
            word: generateWord(),
            learnedCubit: context.read<LearnedCubit>(),
            settingsCubit: context.read<SettingsCubit>(),
          ),
        ),
        BlocProvider(
          create: (context) {
            return AdCubit(
              actionCubit: context.read<ActionCubit>(),
              soundCubit: context.read<SoundCubit>(),
              netWorkStream: context.read<NetworkCubit>().stream,
            );
          },
          lazy: false,
        )
      ],
      child: const HangManApp(),
    ),
  );
}
