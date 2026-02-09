import 'package:flutter/cupertino.dart';

import '../core/gen/assets.gen.dart';

class QuranView extends StatelessWidget {
  const QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: Assets.images.quranBackground.provider(),
              fit: BoxFit.cover
          )
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Assets.images.imgHeader.image()
        ],
      ),
    );
  }
}
