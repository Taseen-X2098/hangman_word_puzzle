import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/base/base.dart';
import 'package:hangman_word_game/utility/utility.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

enum HomeRoundButtonType { rate, share, settings }

final _colors = {
  HomeRoundButtonType.rate: Colors.amber,
  HomeRoundButtonType.share: Colors.blue,
  HomeRoundButtonType.settings: Colors.grey,
};

final _icons = {
  HomeRoundButtonType.rate: Icons.star,
  HomeRoundButtonType.share: Icons.share,
  HomeRoundButtonType.settings: Icons.settings,
};

class HomeRoundButton extends StatelessWidget {
  final HomeRoundButtonType type;
  const HomeRoundButton.rate() : type = HomeRoundButtonType.rate;
  const HomeRoundButton.share() : type = HomeRoundButtonType.share;
  const HomeRoundButton.settings() : type = HomeRoundButtonType.settings;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: const CircleBorder(),
        side: const BorderSide(),
      ),
      onPressed: () {
        context.read<SoundCubit>().playClick();
        switch (type) {
          case HomeRoundButtonType.settings:
            Navigator.of(context).pushNamed(AppRouter.settings);
            break;
          case HomeRoundButtonType.share:
            Share.share('https://play.google.com/store/apps/details?id=com.edu.coder.hangman');
            break;
          case HomeRoundButtonType.rate:
            launch('https://play.google.com/store/apps/details?id=com.edu.coder.hangman');
            break;
        }
      },
      child: Icon(_icons[type], color: _colors[type]),
    );
  }
}
