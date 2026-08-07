import 'package:flutter/material.dart';


class RectangularIndicator extends StatelessWidget {
  const RectangularIndicator(
      {super.key, required this.index, required this.listIndex});

  final int index;
  final int listIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5,
      width: index == listIndex ? 25 : 10,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: index == listIndex ? Theme.of(context).colorScheme.primary : Colors.grey),
    );
  }
}
