import 'package:flutter/material.dart';
import 'package:hangman_word_game/action/widgets/action_hint_button.dart';
import 'package:hangman_word_game/base/widgets/base_home_button.dart';


class ActonButtonsBar extends StatelessWidget {
  const ActonButtonsBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned(left: 20, child: BaseHomeButton()),
          Positioned(
            right: 0,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * .25,
              child: const ActionHintButton(),
            ),
          ),
        ],
      ),
    );
  }
}
