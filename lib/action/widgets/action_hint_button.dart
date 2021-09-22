import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/base/cubits/cubits.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';

class ActionHintButton extends StatelessWidget {
  const ActionHintButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      // padding: const EdgeInsets.only(top: 15),
      padding: EdgeInsets.zero,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(),
          shape: const CircleBorder(),
          fixedSize: const Size(40, 50),
          minimumSize: const Size(40, 50),
          padding: const EdgeInsets.all(10),
        ),
        onPressed: () {
          context.read<SoundCubit>().playClick();
          context.read<AdCubit>().showRewardedAd();
        },
        child: const Icon(Icons.lightbulb, color: Colors.amber),
      ),
    );
  }
}
