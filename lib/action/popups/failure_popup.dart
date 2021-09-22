import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/action/widgets/action_popup_wrapper.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

class FailurePopup extends StatelessWidget {
  const FailurePopup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ActionPopupWrapper(
      type: PopupType.failure,
      children: [
        const SizedBox(height: 20),
        Text('The word was', style: Theme.of(context).defaultTextStyle.copyWith(fontSize: 20)),
        const SizedBox(height: 20),
        BlocBuilder<ActionCubit, ActionState>(
          builder: (context, state) {
            return Text(
              (state.type ==ActionStateType.levelFailed) ? state.word.text : '',
              style: Theme.of(context).defaultTextStyle.copyWith(fontSize: 25),
            );
          },
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
