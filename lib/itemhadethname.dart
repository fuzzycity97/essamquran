import 'package:flutter/material.dart';
import 'package:quranapp/hadestab.dart';
import 'package:quranapp/hadethdetilsscreen.dart';

class ItemHadethName extends StatelessWidget {
  HadethArg hadeth;

  ItemHadethName({required this.hadeth});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(HadethDetilsScreen.routName, arguments: hadeth);
      },
      child: Text(
        hadeth.title,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
