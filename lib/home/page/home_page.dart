import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hangman_word_game/base/base.dart';
import 'package:hangman_word_game/home/home.dart';
import 'package:hangman_word_game/utility/utility.dart';
import 'package:rive/rive.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              alignment: Alignment.center,
              child: SizedBox(
                width: min(size.width * .85, 350),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      width: 250,
                      height: 250,
                      child: RiveAnimation.asset('assets/animations/hanging_hangman.riv'),
                    ),
                    const SizedBox(height: 20),
                    const BaseActionButton(text: 'Play', route: AppRouter.action),
                    const SizedBox(height: 20),
                    const BaseActionButton(text: '2 Player', route: AppRouter.multiplayer),
                    const SizedBox(height: 20),
                    const BaseActionButton(text: 'Learned Words', route: AppRouter.learned),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        HomeRoundButton.rate(),
                        HomeRoundButton.settings(),
                        HomeRoundButton.share(),
                      ],
                    ),
                  ],
                ),
              ),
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
    );
  }
}
