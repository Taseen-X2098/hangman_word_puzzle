import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/utility/app_theme.dart';
import 'package:hangman_word_game/utility/utility.dart';

class ActionHint extends StatelessWidget {
  const ActionHint({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActionCubit, ActionState>(
      builder: (context, state) {
        if (state.word.category != WordCategory.unknown) {
          return Text(
            'hint: ${describeEnum(state.word.category)}',
            textAlign: TextAlign.center,
            style: Theme.of(context).defaultTextStyle.copyWith(fontSize: 18),
          );
        } else {
          return const Text('');
        }
      },
    );
  }
}
