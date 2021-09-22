import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/action/widgets/action_animation.dart';
import 'package:hangman_word_game/action/widgets/action_lives_left.dart';
import 'package:hangman_word_game/action/widgets/action_score_viewer.dart';

class ActionTopRow extends StatelessWidget {
  const ActionTopRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * .35,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            flex: 3,
            child: SizedBox(
              height: MediaQuery.of(context).size.height * .35,
              child: const ActionAnimation(),
            ),
          ),
          Expanded(
            child: BlocBuilder<ActionCubit, ActionState>(
              builder: (context, state) {
                if (state.isMultiplayer) return const SizedBox();
                final width = MediaQuery.of(context).size.width;
                return Column(
                  children: [
                    const ActionLivesLeft(),
                    SizedBox(height: width * .04),
                    const ActionScoreViewer.score(),
                    SizedBox(height: width * .04),
                    const ActionScoreViewer.highScore(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
