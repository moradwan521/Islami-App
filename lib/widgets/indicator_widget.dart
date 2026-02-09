import 'package:flutter/cupertino.dart';

class IndicatorWidget extends StatelessWidget {
  const IndicatorWidget({super.key, required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 100),
      decoration: BoxDecoration(
        color: active ? Color(0xffFFD482) : Color(0xff707070),
        borderRadius: BorderRadius.circular(27),
      ),
      width: active ? 18 : 7,
      height: 7,
      margin: EdgeInsets.all(10),
    );
  }
}
