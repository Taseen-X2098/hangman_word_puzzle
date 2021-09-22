import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';
import 'package:hangman_word_game/utility/app_router.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

class HomePopup extends StatelessWidget {
  const HomePopup({Key? key}) : super(key: key);

  void gotoHome(BuildContext context) {
    Navigator.of(context).popUntil(ModalRoute.withName(AppRouter.home));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Do you really want to quit?',
        textAlign: TextAlign.center,
        style: Theme.of(context).defaultTextStyle,
      ),
      content: SizedBox(
        height: 150,
        width: 250,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton(
              onPressed: () {
                context.read<SoundCubit>().playClick();
                BlocProvider.of<ActionCubit>(context).emitResting();
                gotoHome(context);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                side: const BorderSide(),
              ),
              child: const Text(
                'Yes',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                context.read<SoundCubit>().playClick();
                Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                side: const BorderSide(),
              ),
              child: const Text('No', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
