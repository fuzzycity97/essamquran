import 'package:flutter/material.dart';
import 'package:quranapp/hadestab.dart';
import 'package:quranapp/qurantab.dart';
import 'package:quranapp/sebhatab.dart';
import 'package:quranapp/settingstab.dart';

import 'l10n/app_localizations.dart';


class HomeScreen extends StatefulWidget {
  static const String routName = 'Home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/images/mainback.png',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          appBar: AppBar(
            title: Text(AppLocalizations.of(context)!.app_title,
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyLarge,
            ),
          ),
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(
                canvasColor: Theme
                    .of(context)
                    .primaryColor
            ),
            child: BottomNavigationBar(
              currentIndex: selectedindex,
              onTap: (index) {
                selectedindex = index;
                setState(() {

                });
              },
              items: [
                BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage('assets/images/quran.png')),
                  label: AppLocalizations.of(context)!.quran,
                ),
                BottomNavigationBarItem(icon: ImageIcon(
                    AssetImage('assets/images/quran-quran-svgrepo-com.png')),
                    label: AppLocalizations.of(context)!.hadeth
                ),
                BottomNavigationBarItem(
                    icon: ImageIcon(AssetImage('assets/images/sebha.png')),
                    label: AppLocalizations.of(context)!.sepha
                ),
                BottomNavigationBarItem(icon: Icon(Icons.settings),
                    label: AppLocalizations.of(context)!.setting
                ),

              ],
            ),
          ),
          body: tabs[selectedindex],
        ),
      ],
    );
  }

  List<Widget> tabs = [
    QuranTab(), HadesTab(), SebhaTab(), SttingsTab()
  ];
}
