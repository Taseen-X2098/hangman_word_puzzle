import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';

class BaseActionButton extends StatelessWidget {
  final String route;
  final String text;
  final VoidCallback? callback;
  const BaseActionButton({
    Key? key,
    this.callback,
    required this.route,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        padding: const EdgeInsets.all(15),
        backgroundColor: const Color(0xff64B5F7),
      ),
      onPressed: () {
        context.read<SoundCubit>().playClick();
        if (callback is VoidCallback) {
          callback!();
        } else {
          Navigator.of(context).pushNamed(route);
        }
      },
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}
