import 'package:flutter/material.dart';
import 'package:hangman_word_game/action/widgets/action_keyboard_row.dart';
import 'package:hangman_word_game/utility/helpers.dart';

enum KeyBoardType { single, multi }

class ActionKeyboard extends StatelessWidget {
  final KeyBoardType type;
  const ActionKeyboard({Key? key, this.type = KeyBoardType.single}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * .9,
      child: Column(
        children: const [
          ActionKeyboardRow(["A", "B", "C", "D", "E", "F", "G"]),
          ActionKeyboardRow(["H", "I", "J", "K", "L", "M", "N"]),
          ActionKeyboardRow(["O", "P", "Q", "R", "S", "T", "U"]),
          ActionKeyboardRow(["V", "W", "X", "Y", "Z"], isLastRow: true),
        ],
      ),
    );
  }
}
