import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/base/base.dart';

class ActionPage extends StatelessWidget {
  const ActionPage({Key? key}) : super(key: key);

  void showCustomDialogue(Widget popup, BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierColor: Colors.black54.withOpacity(.5),
      barrierDismissible: false,
      pageBuilder: (_, __, ___) => popup,
      transitionDuration: const Duration(milliseconds: 500),
      transitionBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: Tween(begin: const Offset(0, -1), end: Offset.zero).animate(animation),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ActionCubit, ActionState>(
      listener: (context, state) {
        // ignore: missing_enum_constant_in_switch
        switch (state.type) {
          case ActionStateType.levelSuccess:
            showCustomDialogue(const SuccessPopup(), context);
            context.read<SoundCubit>().playSuccess();
            break;
          case ActionStateType.levelFailed:
            showCustomDialogue(const FailurePopup(), context);
            context.read<SoundCubit>().playFailure();
            break;
          case ActionStateType.gameOver:
            showCustomDialogue(const GameOverPopup(), context);
            context.read<SoundCubit>().playFailure();
            break;
        }
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background.png'),
              fit: BoxFit.cover,
            ),
          ),
          padding: const EdgeInsets.only(top: 35),
          child: Stack(
            children: [
              Column(
                children: const [
                  ActonButtonsBar(),
                  SizedBox(height: 10),
                  ActionTopRow(),
                  ActionWord(),
                  SizedBox(height: 10),
                  ActionHint(),
                  SizedBox(height: 10),
                  ActionKeyboard(),
                ],
              ),
              const Positioned.fill(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: BaseAdWidget(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
