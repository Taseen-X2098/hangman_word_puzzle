import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';
import 'package:hangman_word_game/utility/helpers.dart';

class ActionKeyboardButton extends StatelessWidget {
  final String char;
  const ActionKeyboardButton(this.char);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final fixedSize = Size(size.width * 0.08, size.width * 0.08 * 5 / 4);
    final minimumSize = Size(size.width * 0.08, size.width * 0.08 * 5 / 4);
    log([size.width * 0.08, size.width * 0.08 * 5 / 4]);

    return BlocBuilder<ActionCubit, ActionState>(
      builder: (context, state) {
        Color color = Colors.black;
        if (state.usedCorrectCharacters.contains(char)) {
          color = Colors.green;
        } else if (state.usedInCorrectCharacters.contains(char)) {
          color = Colors.red;
        }
        return SizedBox(
          width: fixedSize.width,
          height: fixedSize.height,
          child: TextButton(
            style: TextButton.styleFrom(
              minimumSize: minimumSize,
              fixedSize: fixedSize,
              side: BorderSide(color: color),
            ),
            onPressed: () {
              if (state.usedCorrectCharacters.contains(char) ||
                  state.usedInCorrectCharacters.contains(char)) {
                return;
              }
              if (BlocProvider.of<ActionCubit>(context).addCharacter(char)) {
                context.read<SoundCubit>().playCorrect();
              } else {
                context.read<SoundCubit>().playInCorrect();
              }
            },
            child: Text(
              char,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, color: color),
            ),
          ),
        );
      },
    );
  }
}
