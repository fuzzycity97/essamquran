import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quranapp/appcolors.dart';
import 'package:quranapp/itemsoradetils.dart';

class SouraDetilsScreen extends StatefulWidget {
  static const String routName = 'soradetils';

  @override
  State<SouraDetilsScreen> createState() => _SouraDetilsScreenState();
}

class _SouraDetilsScreenState extends State<SouraDetilsScreen> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as SoraDetilsArgs;
    if (verses.isEmpty) {
      loadfiles(args.index);
    }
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
              args.name,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          body: verses.isEmpty
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primarylightcolor,
                  ),
                )
              : ListView.builder(
                  itemBuilder: (context, index) {
                    return ItemSoraDetils(content: verses[index], index: index);
                  },
                  itemCount: verses.length,
                ),
        ),
      ],
    );
  }

  void loadfiles(int index) async {
    String content = await rootBundle.loadString(
      'assets/files/${index + 1}.txt',
    );
    List<String> lines = content.split('\n');
    verses = lines;
    setState(() {});
  }
}

class SoraDetilsArgs {
  String name;
  int index;

  SoraDetilsArgs({required this.name, required this.index});
}
