import 'package:flutter/material.dart';

class ItemHadethDetils extends StatelessWidget {
  String content;

  ItemHadethDetils({required this.content});

  @override
  Widget build(BuildContext context) {
    return Text(
      content,
      textDirection: TextDirection.rtl,
      style: Theme.of(context).textTheme.titleLarge,
    );
  }
}
