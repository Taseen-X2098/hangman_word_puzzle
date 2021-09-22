import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';

class SettingsButton extends StatelessWidget {
  final String text;
  final bool showGreenBorder;
  final VoidCallback onPressed;
  const SettingsButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.showGreenBorder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: const EdgeInsets.all(15),
        side: showGreenBorder ? const BorderSide(color: Colors.green, width: 2) : null,
        shape: showGreenBorder ? const CircleBorder() : null,
      ),
      onPressed: () {
        context.read<SoundCubit>().playClick();
        onPressed();
      },
      child: Text(text, style: const TextStyle(color: Colors.black, fontSize: 20)),
    );
  }
}
