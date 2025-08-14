import 'package:flutter/material.dart';

class CustomHorizontalList extends StatelessWidget {
  final Widget Function(BuildContext, int) itemBuilder;
  final int itemCount;
  final double itemWidth;
  final EdgeInsetsGeometry padding;

  const CustomHorizontalList({
    super.key,
    required this.itemBuilder,
    this.itemCount = 7,
    this.itemWidth = 150,
    this.padding = const EdgeInsets.symmetric(horizontal: 8),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return SizedBox(
            width: itemWidth,
            child: itemBuilder(context, index),
          );
        },
      ),
    );
  }
}
