part of 'learned_cubit.dart';

class LearnedState extends Equatable {
  final List<String> words;
  const LearnedState([this.words = const []]);

  @override
  List<Object> get props => [words];
}
