import 'package:flutter/material.dart';
import 'package:hangman_word_game/action/pages/action_page.dart';
import 'package:hangman_word_game/action/pages/multiplayer_page.dart';
import 'package:hangman_word_game/home/page/home_page.dart';
import 'package:hangman_word_game/learned_words/pages/learned_page.dart';
import 'package:hangman_word_game/settings/pages/settings_page.dart';

// ignore: avoid_classes_with_only_static_members
class AppRouter {
  static const home = '/';
  static const action = '/action';
  static const multiplayer = '/multiplayer';
  static const learned = '/learned';
  static const settings = '/settings';
  static final routeObserver = RouteObserver<ModalRoute<void>>();

  static final routes = <String, Widget Function(BuildContext)>{
    home: (_) => const HomePage(),
    action: (_) => const ActionPage(),
    multiplayer: (_) => const MultiplayerPage(),
    learned: (_) => const LearnedPage(),
    settings: (_) => const SettingsPage(),
  };

  // static Route<dynamic>? onGenerateRoute(RouteSettings routeSettings) {
  //   switch (routeSettings.name) {
  //     case home:
  //       return MaterialPageRoute(builder: (_) => const HomePage());
  //     case action:
  //       return MaterialPageRoute(builder: (_) => const ActionPage());
  //     case multiplayer:
  //       return MaterialPageRoute(builder: (_) => const MultiplayerPage());
  //     case learned:
  //       return MaterialPageRoute(builder: (_) => const LearnedPage());
  //     case settings:
  //       return MaterialPageRoute(builder: (_) => const SettingsPage());
  //   }
  // }
}
