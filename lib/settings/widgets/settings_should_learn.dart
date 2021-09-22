import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/settings/cubit/settings_cubit.dart';
import 'package:hangman_word_game/settings/widgets/settings_button.dart';


class SettingsLearnFromTwoRow extends StatelessWidget {
  const SettingsLearnFromTwoRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(width: 30),
        BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            return SettingsButton(
              text: 'Yes',
              onPressed: () {
                context.read<SettingsCubit>().setSettings(shouldLearnFrom2players: true);
              },
              showGreenBorder: state.learnFrom2players,
            );
          },
        ),
        const SizedBox(width: 30),
        BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            return SettingsButton(
              text: 'No',
              onPressed: () {
                context.read<SettingsCubit>().setSettings(shouldLearnFrom2players: false);
              },
              showGreenBorder: !state.learnFrom2players,
            );
          },
        ),
      ],
    );
  }
}
