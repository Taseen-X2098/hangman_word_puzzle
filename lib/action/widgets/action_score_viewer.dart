import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

enum ScoreViewerType { score, highScore }

class ActionScoreViewer extends StatelessWidget {
  final ScoreViewerType type;
  const ActionScoreViewer.score({Key? key})
      : type = ScoreViewerType.score,
        super(key: key);
  const ActionScoreViewer.highScore({Key? key})
      : type = ScoreViewerType.highScore,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = (type == ScoreViewerType.score) ? Colors.blue : Colors.red;
    final textStyle = Theme.of(context).defaultTextStyle.copyWith(color: color);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 45,
          width: 45,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color, width: 2),
          ),
          child: (type == ScoreViewerType.score)
              ? BlocBuilder<ActionCubit, ActionState>(
                  buildWhen: (previous, current) => previous.score != current.score,
                  builder: (context, state) => Text(state.score.toString(), style: textStyle),
                )
              : BlocBuilder<ActionCubit, ActionState>(
                  buildWhen: (previous, current) => previous.highScore != current.highScore,
                  builder: (context, state) =>
                      Text(state.highScore.toString(), style: textStyle),
                ),
        ),
        const SizedBox(height: 5),
        Text(
          '${(type == ScoreViewerType.highScore) ? 'high' : ''} score',
          style: textStyle,
        )
      ],
    );
  }
}
