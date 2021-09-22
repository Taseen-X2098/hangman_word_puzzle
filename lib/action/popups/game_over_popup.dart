import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';
import 'package:hangman_word_game/utility/app_router.dart';

class GameOverPopup extends StatelessWidget {
  const GameOverPopup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Game Over',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.red),
      ),
      content: Container(
        height: 270,
        width: 150,
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('The word was', style: Theme.of(context).textTheme.headline5),
            const SizedBox(height: 20),
            BlocBuilder<ActionCubit, ActionState>(
              builder: (context, state) {
                return Text(
                  state.word.text,
                  style: Theme.of(context).textTheme.bodyText1?.copyWith(fontSize: 25),
                );
              },
            ),
            const SizedBox(height: 50),
            TextButton(
              onPressed: () {
                context.read<SoundCubit>().playClick();
                Navigator.of(context).pop();
                BlocProvider.of<ActionCubit>(context).startGame();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 12),
              ),
              child: const Text(
                'Try again',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                context.read<SoundCubit>().playClick();
                Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRouter.home,
                  (route) => false,
                );
                BlocProvider.of<ActionCubit>(context).emitResting();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 20),
              ),
              child: const Text('Back to home', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
