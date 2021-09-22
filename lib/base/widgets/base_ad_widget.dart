import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hangman_word_game/base/cubits/ad_cubit/ad_cubit.dart';


class BaseAdWidget extends StatelessWidget {
  const BaseAdWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdCubit, AdState>(
      builder: (context, state) {
        switch (state.type) {
          case AdStateType.loaded:
            return SizedBox(
              height: 50,
              child: AdWidget(
                ad: context.read<AdCubit>().getBannerAdWidget()..load(),
              ),
            );
          default:
            return const SizedBox();
        }
      },
    );
  }
}
