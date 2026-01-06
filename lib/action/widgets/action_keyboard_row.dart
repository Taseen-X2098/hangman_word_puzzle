import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/widgets/action_keyboard_button.dart';
import 'package:hangman_word_game/action/widgets/multiplayer_keyboard_button.dart';
import 'package:hangman_word_game/base/cubits/multiplayer_cubit.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';
import 'package:hangman_word_game/utility/helpers.dart';

extension IndexedMap<T> on List<T> {
  Iterable<Y> indexedMap<Y>(Y Function(int, T) cb) {
    return asMap().entries.map((e) => cb(e.key, e.value));
  }
}

class ActionKeyboardRow extends StatelessWidget {
  final bool isLastRow;
  final List<String> chars;
  const ActionKeyboardRow(this.chars, {this.isLastRow = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MultiplayerCubit, MultiplayerState>(
      buildWhen: (previous, current) => previous.isMultiplayer != current.isMultiplayer,
      builder: (context, state) {
        final modifiedChars = List.of(chars);
        final size = MediaQuery.of(context).size;
        final padding = size.width * 0.03;
        final paddingVertical = padding * .5;
        log(padding);

        if (state.isMultiplayer && isLastRow) modifiedChars.add('last');

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: modifiedChars.indexedMap((index, char) {
            if (char == 'last') {
              return Padding(
                padding: const EdgeInsets.only(left: 25),
                child: TextButton(
                  style: TextButton.styleFrom(
                    fixedSize: const Size(60, 40),
                    minimumSize: const Size(60, 40),
                    side: const BorderSide(),
                  ),
                  onPressed: () {
                    context.read<SoundCubit>().playClick();
                    BlocProvider.of<MultiplayerCubit>(context).state.onDeletePressed?.call();
                  },
                  child: Image.asset('assets/images/classic_close.png'),
                ),
              );
            }
            if (index == 0) {
              return Padding(
                padding: EdgeInsets.fromLTRB(0, paddingVertical, padding, paddingVertical),
                child: (state.isMultiplayer)
                    ? MultiplayerKeyboardButton(char)
                    : ActionKeyboardButton(char),
              );
            }
            return Padding(
              padding: EdgeInsets.fromLTRB(padding, paddingVertical, 0, paddingVertical),
              child: (state.isMultiplayer)
                  ? MultiplayerKeyboardButton(char)
                  : ActionKeyboardButton(char),
            );
          }).toList(),
        );
      },
    );
  }
}
