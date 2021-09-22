import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/cubit/action_cubit.dart';

// (x/2)(n+1) + xn = w
// nx/2 + x/2 + xn = w
// x(n/2 + 1/2 + n) = w
// x((n + 1 + 2n) / 2) = w
// x((3n + 1) / 2) = w
// x = w / ((3n + 1) / 2)
// x = 2w / (3n + 1)

class ActionWord extends StatelessWidget {
  const ActionWord({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActionCubit, ActionState>(
      buildWhen: (previous, current) {
        return (previous.word.text != current.word.text) ||
            (previous.usedCorrectCharacters != current.usedCorrectCharacters);
      },
      builder: (context, state) {
        final wordLength = state.word.text.length;
        final availableWidth = MediaQuery.of(context).size.width * .9;
        final maximumWidth = (25 * wordLength) + (12.5 * (wordLength + 1));
        final widthForWidget = min(availableWidth, maximumWidth);
        final widthPerCharacter = (2 * widthForWidget) / ((3 * wordLength) + 1);
        final paddingPixels = widthPerCharacter / 2;

        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: state.word.text.split('').asMap().entries.map((char) {
            return Padding(
              padding: (char.key == 0)
                  ? EdgeInsets.symmetric(horizontal: paddingPixels)
                  : EdgeInsets.only(right: paddingPixels),
              child: Container(
                padding: const EdgeInsets.only(bottom: 5),
                width: widthPerCharacter,
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(width: 3)),
                ),
                child: (state.usedCorrectCharacters.contains(char.value))
                    ? Text(
                        char.value,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: widthPerCharacter,
                          color: Colors.blue,
                          fontFamily: 'PumpedUpKicks',
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : Text(' ', style: TextStyle(fontSize: widthPerCharacter)),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
