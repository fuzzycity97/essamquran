import 'package:flutter/material.dart';

import 'hadestab.dart';
import 'itemhadethdetils.dart';

class HadethDetilsScreen extends StatelessWidget {
  static const String routName = 'hadethdetils';

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as HadethArg;

    return Stack(
      children: [
        Image.asset(
          'assets/images/mainback.png',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          appBar: AppBar(
            title: Text(
              args.title,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          body: ListView.builder(
            itemBuilder: (context, index) {
              return ItemHadethDetils(content: args.content[index]);
            },
            itemCount: args.content.length,
          ),
        ),
      ],
    );
  }
}
