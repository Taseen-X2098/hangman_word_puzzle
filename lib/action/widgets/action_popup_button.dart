import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';

class ActionPopupButton extends StatelessWidget {
  const ActionPopupButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActionCubit, ActionState>(
      buildWhen: (previous, current) => previous.isMultiplayer != current.isMultiplayer,
      builder: (context, state) {
        return TextButton(
          onPressed: () {
            context.read<SoundCubit>().playClick();
            Navigator.of(context).pop();
            if (state.isMultiplayer) {
              Navigator.of(context).pop();
              BlocProvider.of<ActionCubit>(context).emitResting();
            } else {
              BlocProvider.of<ActionCubit>(context).gotoNextLevel();
            }
          },
          style: TextButton.styleFrom(
            backgroundColor: Colors.green,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            side: const BorderSide(),
          ),
          child: Text(
            state.isMultiplayer ? 'OK' : 'NEXT',
            style: const TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }
}
