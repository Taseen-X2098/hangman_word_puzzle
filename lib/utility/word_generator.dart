import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:hangman_word_game/utility/words/animals.dart';
import 'package:hangman_word_game/utility/words/birds.dart';
import 'package:hangman_word_game/utility/words/countries.dart';
import 'package:hangman_word_game/utility/words/education.dart';
import 'package:hangman_word_game/utility/words/agriculture.dart';
import 'package:hangman_word_game/utility/words/flowers.dart';
import 'package:hangman_word_game/utility/words/fruits.dart';
import 'package:hangman_word_game/utility/words/furnitures.dart';
import 'package:hangman_word_game/utility/words/house.dart';
import 'package:hangman_word_game/utility/words/occupations.dart';
import 'package:hangman_word_game/utility/words/organs.dart';
import 'package:hangman_word_game/utility/words/sports.dart';
import 'package:hangman_word_game/utility/words/technology.dart';
import 'package:hangman_word_game/utility/words/vegetables.dart';
import 'package:hangman_word_game/utility/words/vehichles.dart';

enum WordCategory {
  agriculture,
  animals,
  birds,
  countries,
  education,
  flowers,
  fruits,
  furniture,
  house,
  occupations,
  organs,
  sports,
  technology,
  unknown,
  vegetables,
  vehicles,
}

final _words = <WordCategory, List<String>>{
  WordCategory.agriculture: agriculture,
  WordCategory.animals: animals,
  WordCategory.birds: birds,
  WordCategory.countries: countries,
  WordCategory.education: education,
  WordCategory.flowers: flowers,
  WordCategory.fruits: fruits,
  WordCategory.furniture: furniture,
  WordCategory.house: house,
  WordCategory.occupations: occupations,
  WordCategory.organs: organs,
  WordCategory.sports: sports,
  WordCategory.technology: technology,
  WordCategory.vegetables: vegetables,
  WordCategory.vehicles: vehicles,
};

class Word extends Equatable {
  final String text;
  final WordCategory category;
  const Word({required this.text, required this.category});

  @override
  List<Object?> get props => [text, category];

}

final _random = Random();
final _categories = List.of(WordCategory.values)..remove(WordCategory.unknown);

Word generateWord() {
  final category = _categories[_random.nextInt(_categories.length)];
  final words = _words[category]!;
  final word = words[_random.nextInt(words.length)];
  return Word(text: word, category: category);
}
