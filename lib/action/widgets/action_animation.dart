import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:rive/rive.dart';

class ActionAnimation extends StatelessWidget {
  const ActionAnimation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SMINumber? _stage;

    return BlocListener<ActionCubit, ActionState>(
      listenWhen: (previous, current) => previous.chancesLeft != current.chancesLeft,
      listener: (context, state) {
        if (_stage == null) return;
        if (!_stage!.controller.isActive) {
          _stage!.change((8 - state.chancesLeft).toDouble());
        } else {
          late void Function() listener;
          listener = () {
            if (_stage!.controller.isActive) return;
            _stage!.change((8 - state.chancesLeft).toDouble());
            _stage!.controller.isActiveChanged.removeListener(listener);
          };
          _stage!.controller.isActiveChanged.addListener(listener);
        }
      },
      child: RiveAnimation.asset(
        'assets/animations/hangman.riv',
        onInit: (Artboard artboard) {
          final controller = StateMachineController.fromArtboard(artboard, 'state_machine');
          artboard.addController(controller!);
          _stage = controller.findInput<double>('stage')! as SMINumber;
        },
      ),
    );
  }
}
