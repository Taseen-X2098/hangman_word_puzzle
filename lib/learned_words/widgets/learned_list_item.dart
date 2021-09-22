import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/learned_words/learned_words.dart';
import 'package:hangman_word_game/utility/utility.dart';


class LearnedListItem extends StatelessWidget {
  const LearnedListItem({
    Key? key,
    required this.word,
    required this.index,
  }) : super(key: key);

  final int index;
  final String word;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).defaultTextStyle.copyWith(fontSize: 20);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(word, style: textStyle),
          IconButton(
            onPressed: () => context.read<LearnedCubit>().deleteWordAt(index),
            icon: const Icon(Icons.delete, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
