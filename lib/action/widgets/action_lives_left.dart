import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

class ActionLivesLeft extends StatelessWidget {
  const ActionLivesLeft({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textStyle =
        Theme.of(context).defaultTextStyle.copyWith(color: const Color(0xffF431EF));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 45,
          width: 45,
          child: Stack(
            children: [
              Image.asset('assets/icons/heart_icon.png'),
              Center(
                child: BlocBuilder<ActionCubit, ActionState>(
                  buildWhen: (previous, current) => previous.livesLeft != current.livesLeft,
                  builder: (context, state) =>
                      Text(state.livesLeft.toString(), style: textStyle),
                ),
              ),
            ],
          ),
        ),
        Text('lives left', style: textStyle),
      ],
    );
  }
}
