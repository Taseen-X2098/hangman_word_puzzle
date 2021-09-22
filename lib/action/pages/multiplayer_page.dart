import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/action/action.dart';
import 'package:hangman_word_game/base/base.dart';
import 'package:hangman_word_game/utility/utility.dart';
import 'package:rive/rive.dart';

class MultiplayerPage extends StatefulWidget {
  const MultiplayerPage({Key? key}) : super(key: key);

  @override
  _MultiplayerPageState createState() => _MultiplayerPageState();
}

class _MultiplayerPageState extends State<MultiplayerPage> with RouteAware {
  String text = '';
  bool isTextValid = false;
  String errMsg = 'word should contain at least 3 characters';

  void validateText() {
    if (text.length < 3) {
      isTextValid = false;
      errMsg = 'word should contain at least 3 characters';
    } else if (text.length > 10) {
      isTextValid = false;
      errMsg = 'word should not contain more than 10 characters ';
    } else {
      isTextValid = true;
    }
  }

  @override
  void didChangeDependencies() {
    AppRouter.routeObserver.subscribe(this, ModalRoute.of(context)!);
    super.didChangeDependencies();
  }

  void initialize() {
    BlocProvider.of<MultiplayerCubit>(context).init(
      onClick: (char) {
        setState(() {
          text += char;
          validateText();
        });
      },
      onDelete: () {
        setState(() {
          if (text.isEmpty) return;
          text = text.substring(0, text.length - 1);
          validateText();
        });
      },
    );
    setState(() {
      text = '';
      isTextValid = false;
    });
  }

  @override
  void didPopNext() => initialize();

  @override
  void didPush() => initialize();

  void pagePopped() {
    BlocProvider.of<MultiplayerCubit>(context).setMultiplayer(isMultiplayer: false);
  }

  @override
  void didPushNext() => pagePopped();

  @override
  void didPop() => pagePopped();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: const Padding(
        padding: EdgeInsets.only(top: 8.0),
        child: BaseHomeButton(force: true),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      body: Align(
        alignment: Alignment.topCenter,
        child: Container(
          padding: const EdgeInsets.only(top: 100),
          width: MediaQuery.of(context).size.width * .9,
          child: Stack(
            children: [
              Column(
                children: [
                  Text(
                    'Choose a word to continue',
                    style: Theme.of(context).textTheme.headline6,
                  ),
                  const SizedBox(height: 180),
                  Container(
                    constraints: const BoxConstraints(minWidth: 100),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(width: 2)),
                    ),
                    child: Text(text, style: const TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(height: 5),
                  if (!isTextValid)
                    Text(
                      errMsg,
                      style: const TextStyle(fontSize: 15, color: Colors.red),
                    ),
                  const SizedBox(height: 10),
                  const ActionKeyboard(),
                  const SizedBox(height: 15),
                  BaseActionButton(
                    route: AppRouter.action,
                    text: 'Continue',
                    callback: () {
                      if (isTextValid) {
                        BlocProvider.of<ActionCubit>(context).startGame(
                          word: Word(text: text, category: WordCategory.unknown),
                        );
                        Navigator.of(context).pushNamed(AppRouter.action);
                      }
                    },
                  ),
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

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
