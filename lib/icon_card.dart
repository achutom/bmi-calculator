import 'package:flutter/material.dart';
import 'home_page.dart';

const textStyle = TextStyle(
  fontSize: 20.0,
  color: textColour,
);

class IconCard extends StatelessWidget {
  const IconCard({Key? key, this.icon = Icons.add, this.text = ""})
      : super(key: key);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: iconSize,
        ),
        const SizedBox(
          height: 15.0,
        ),
        Text(
          text,
          style: textStyle,
        )
      ],
    );
  }
}
