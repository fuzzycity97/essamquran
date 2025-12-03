import 'package:flutter/material.dart';
import 'package:quranapp/soradetilsscreen.dart';

class ItemSoraName extends StatelessWidget {
  String name;
  int index;

  ItemSoraName({required this.name, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(
          SouraDetilsScreen.routName,
          arguments: SoraDetilsArgs(name: name, index: index),
        );
      },
      child: Text(
        name,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
