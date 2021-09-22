import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/popups/home_popup.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';
import 'package:hangman_word_game/utility/app_router.dart';

class BaseHomeButton extends StatelessWidget {
  final bool force;
  const BaseHomeButton({Key? key, this.force = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      // padding: const EdgeInsets.only(top: 15),
      padding: EdgeInsets.zero,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(),
          shape: const CircleBorder(),
          fixedSize: const Size(50, 50),
          minimumSize: const Size(50, 50),
          padding: const EdgeInsets.all(10),
        ),
        onPressed: () {
          context.read<SoundCubit>().playClick();
          if (force) {
            Navigator.of(context).popUntil(ModalRoute.withName(AppRouter.home));
          } else {
            showGeneralDialog(
              context: context,
              pageBuilder: (_, __, ___) => const HomePopup(),
              transitionDuration: const Duration(milliseconds: 500),
              transitionBuilder: (_, animation, __, child) {
                return SlideTransition(
                  position:
                      Tween(begin: const Offset(0, -1), end: Offset.zero).animate(animation),
                  child: child,
                );
              },
            );
          }
        },
        child: const Icon(Icons.home_outlined, color: Colors.blue),
      ),
    );
  }
}
