import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quranapp/homescreen.dart';
import 'package:quranapp/mythemedata.dart';
import 'package:quranapp/provider/addconfigprovider.dart';
import 'package:quranapp/soradetilsscreen.dart';

import 'hadethdetilsscreen.dart';
import 'l10n/app_localizations.dart';


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return MaterialApp(
      theme: MythemeData.lightmode,
      initialRoute: HomeScreen.routName,
      routes: {
        HomeScreen.routName: (context) => HomeScreen(),
        SouraDetilsScreen.routName: (context) => SouraDetilsScreen(),
        HadethDetilsScreen.routName: (context) => HadethDetilsScreen()
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(provider.applanguge),
    );
  }
}
