import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/base/cubits/multiplayer_cubit.dart';

class MultiplayerKeyboardButton extends StatelessWidget {
  final String char;
  const MultiplayerKeyboardButton(this.char);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final fixedSize = Size(size.width * 0.08, size.width * 0.08 * 5 / 4);
    return SizedBox(
      width: fixedSize.width,
      height: fixedSize.height,
      child: TextButton(
        style: TextButton.styleFrom(
          fixedSize: fixedSize,
          minimumSize: fixedSize,
          side: const BorderSide(),
        ),
        onPressed: () {
          BlocProvider.of<MultiplayerCubit>(context).state.onPressed?.call(char);
        },
        child: Text(
          char,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, color: Colors.black),
        ),
      ),
    );
  }
}
