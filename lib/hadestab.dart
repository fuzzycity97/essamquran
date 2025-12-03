import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quranapp/itemhadethname.dart';

import 'appcolors.dart';
import 'l10n/app_localizations.dart';

class HadesTab extends StatefulWidget {
  @override
  State<HadesTab> createState() => _HadesTabState();
}

class _HadesTabState extends State<HadesTab> {
  List<HadethArg> ahadethlist = [];

  @override
  Widget build(BuildContext context) {
    if (ahadethlist.isEmpty) {
      loadhadethfile();
    }

    return Column(
      children: [
        Expanded(child: Image.asset('assets/images/logo.png')),
        Divider(color: AppColors.primarylightcolor, thickness: 3),
        Text(
          AppLocalizations.of(context)!.haseth_name,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Divider(color: AppColors.primarylightcolor, thickness: 3),
        Expanded(
          flex: 2,
          child: ahadethlist.isEmpty
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primarylightcolor,
                  ),
                )
              : ListView.separated(
                  separatorBuilder: (context, index) {
                    return Divider(
                      color: AppColors.primarylightcolor,
                      thickness: 3,
                    );
                  },
                  itemBuilder: (context, index) {
                    return ItemHadethName(hadeth: ahadethlist[index]);
                  },
                  itemCount: ahadethlist.length,
                ),
        ),
      ],
    );
  }

  void loadhadethfile() async {
    String hadethcontant = await rootBundle.loadString(
      'assets/files/hadeth.txt',
    );
    List<String> hadethlist = hadethcontant.split('#\r\n');
    for (int i = 0; i < hadethlist.length; i++) {
      /// test
      //print(hadethlist[i]);
      List<String> hadethline = hadethlist[i].split('\n');
      String title = hadethline[0];
      hadethline.removeAt(0);
      HadethArg hadeth = HadethArg(title: title, content: hadethline);
      ahadethlist.add(hadeth);
      setState(() {});
    }
  }
}

class HadethArg {
  String title;
  List<String> content;

  HadethArg({required this.title, required this.content});
}
