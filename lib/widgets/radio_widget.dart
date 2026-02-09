import 'package:flutter/material.dart';

class RadioWidget extends StatelessWidget {
  const RadioWidget({
    super.key,
    this.icon1 = Icons.play_arrow,
    this.icon2 = Icons.volume_up_sharp,
    required this.img,
    required this.text,
  });

  final IconData icon1;
  final IconData icon2;
  final Image img;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 133,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffE2BE7F),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(height: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              img,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 30),
                  Icon(icon1, size: 50),
                  Icon(icon2, size: 40),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
