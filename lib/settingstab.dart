import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quranapp/appcolors.dart';
import 'package:quranapp/langugebottomsheet.dart';
import 'package:quranapp/provider/addconfigprovider.dart';

import 'l10n/app_localizations.dart';

class SttingsTab extends StatefulWidget {
  @override
  State<SttingsTab> createState() => _SttingsTabState();
}

class _SttingsTabState extends State<SttingsTab> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return Container(
      margin: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.language,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 15),
          InkWell(
            onTap: () {
              showLangugeBottomSheet();
            },
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primarylightcolor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    provider.applanguge == 'en'
                        ? AppLocalizations.of(context)!.english
                        : AppLocalizations.of(context)!.arabic,
                  ),

                  Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showLangugeBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => LangugeBottomSheet(),
    );
  }
}
