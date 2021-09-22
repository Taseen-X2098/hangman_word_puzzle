import 'package:flutter/material.dart';
import 'package:hangman_word_game/utility/app_router.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

class HangManApp extends StatelessWidget {

  const HangManApp() : super();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hangman - word game',
      theme: theme,
      navigatorObservers: [AppRouter.routeObserver],
      routes: AppRouter.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
