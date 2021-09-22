import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/action/widgets/action_popup_wrapper.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

class SuccessPopup extends StatelessWidget {
  const SuccessPopup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ActionPopupWrapper(
      type: PopupType.success,
      children: [
        Container(
          width: 90,
          height: 90,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.green),
            borderRadius: const BorderRadius.all(Radius.circular(50)),
          ),
          child: const Icon(Icons.done, size: 70, color: Colors.green),
        ),
        const SizedBox(height: 15),
        BlocBuilder<ActionCubit, ActionState>(
          builder: (context, state) {
            return Text(
              (state.type == ActionStateType.levelSuccess) ? state.word.text : '',
              style: Theme.of(context).defaultTextStyle.copyWith(fontSize: 25),
            );
          },
        ),
        const SizedBox(height: 15),
      ],
    );
  }
}
