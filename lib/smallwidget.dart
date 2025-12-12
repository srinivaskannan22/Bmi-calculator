import 'package:flutter/material.dart';

class SmallWidget extends StatelessWidget {
  final Color color;
  final Widget? cardChild;

  const SmallWidget({
    super.key,
    required this.color,
    this.cardChild,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: color,
      ),
      child: cardChild,
    );
  }
}
