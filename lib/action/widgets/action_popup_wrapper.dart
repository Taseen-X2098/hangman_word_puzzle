import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/cubit/action_cubit.dart';

import 'package:hangman_word_game/action/widgets/action_popup_button.dart';
import 'package:hangman_word_game/utility/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

enum PopupType { success, failure }

class ActionPopupWrapper extends StatelessWidget {
  const ActionPopupWrapper({
    Key? key,
    required this.type,
    required this.children,
  }) : super(key: key);

  final PopupType type;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        type == PopupType.success ? 'Success' : 'Failure',
        textAlign: TextAlign.center,
        style: Theme.of(context).defaultTextStyle.copyWith(
              color: type == PopupType.success ? Colors.green : Colors.red,
            ),
      ),
      content: Container(
        height: 280,
        width: 150,
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...children,
            BlocBuilder<ActionCubit, ActionState>(
              builder: (context, state) {
                return TextButton(
                  onPressed: () {
                    launch('https://en.wikipedia.org/wiki/${state.word.text.toLowerCase()}');
                  },
                  child: const Text('Learn more'),
                );
              },
            ),
            const ActionPopupButton(),
          ],
        ),
      ),
    );
  }
}
