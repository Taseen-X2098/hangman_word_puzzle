import 'package:flutter/material.dart';
import 'package:hangman_word_game/learned_words/learned_words.dart';

class LearnedList extends StatelessWidget {
  final int itemCount;
  final List<String> words;
  const LearnedList({
    Key? key,
    required this.itemCount,
    required this.words,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: itemCount + 1,
      separatorBuilder: (context, index) => const Divider(height: 2, color: Colors.black),
      itemBuilder: (context, index) {
        if (index == itemCount) {
          return const SizedBox(height: 50);
        }
        return LearnedListItem(word: words[index], index: index);
      },
    );
  }
}
