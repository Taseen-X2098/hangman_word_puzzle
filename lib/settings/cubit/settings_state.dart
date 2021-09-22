part of 'settings_cubit.dart';

class SettingsState extends Equatable {
  final bool learnFrom2players;
  const SettingsState({required this.learnFrom2players});

  @override
  List<Object> get props => [learnFrom2players];
}
