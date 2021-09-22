import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hangman_word_game/base/base.dart';
import 'package:hangman_word_game/learned_words/learned_words.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

class LearnedPage extends StatelessWidget {
  const LearnedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).defaultTextStyle.copyWith(fontSize: 30);
    return Scaffold(
      floatingActionButton: const Padding(
        padding: EdgeInsets.only(top: 8.0),
        child: BaseHomeButton(force: true),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      body: Container(
        padding: const EdgeInsets.only(top: 90),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: BlocBuilder<LearnedCubit, LearnedState>(
          builder: (context, state) {
            if (state.words.isEmpty) {
              return Center(child: Text('No words yet!', style: textStyle));
            }
            return Column(
              children: [
                Expanded(
                  child: LearnedList(itemCount: state.words.length, words: state.words),
                ),
                const BaseAdWidget(),
              ],
            );
          },
        ),
      ),
    );
  }
}
