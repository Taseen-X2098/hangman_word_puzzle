import 'package:flutter/material.dart';
import 'package:hangman_word_game/base/base.dart';
import 'package:hangman_word_game/settings/settings.dart';
import 'package:hangman_word_game/utility/app_theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: const BaseHomeButton(force: true),
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      body: Container(
        padding: const EdgeInsets.only(top: 90),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Stack(
            children: [
              Column(
                children: [
                  Text(
                    'Sounds',
                    style: Theme.of(context).defaultTextStyle.copyWith(fontSize: 25),
                  ),
                  const SizedBox(height: 20),
                  const SettingsSoundRow(),
                  const SizedBox(height: 40),
                  Text(
                    'Learn words from 2 players mode',
                    style: Theme.of(context).defaultTextStyle.copyWith(fontSize: 15),
                  ),
                  const SizedBox(height: 20),
                  const SettingsLearnFromTwoRow(),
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
