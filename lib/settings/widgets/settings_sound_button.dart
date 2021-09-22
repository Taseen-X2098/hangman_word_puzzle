import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman_word_game/base/cubits/sound_cubit.dart';
import 'package:hangman_word_game/settings/widgets/settings_button.dart';


class SettingsSoundRow extends StatelessWidget {
  const SettingsSoundRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlocBuilder<SoundCubit, bool>(
          builder: (context, state) {
            return SettingsButton(
              text: 'ON',
              showGreenBorder: state,
              onPressed: () => context.read<SoundCubit>().setSound(on: true),
            );
          },
        ),
        const SizedBox(width: 30),
        BlocBuilder<SoundCubit, bool>(
          builder: (context, state) {
            return SettingsButton(
              text: 'OFF',
              showGreenBorder: !state,
              onPressed: () => context.read<SoundCubit>().setSound(on: false),
            );
          },
        ),
      ],
    );
  }
}
