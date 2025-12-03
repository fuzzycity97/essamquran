import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quranapp/appcolors.dart';
import 'package:quranapp/provider/addconfigprovider.dart';

import 'l10n/app_localizations.dart';

class LangugeBottomSheet extends StatefulWidget {
  @override
  State<LangugeBottomSheet> createState() => _LangugeBottomSheetState();
}

class _LangugeBottomSheetState extends State<LangugeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return Container(
      color: AppColors.whitecolor,
      margin: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              provider.changeLanguge('en');
            },
            child: provider.applanguge == 'en'
                ? getSelectedItemWidget(AppLocalizations.of(context)!.english)
                : getInSelectedItemWidget(
                    AppLocalizations.of(context)!.english,
                  ),
          ),
          SizedBox(height: 20),
          InkWell(
            onTap: () {
              provider.changeLanguge('ar');
            },
            child: provider.applanguge == 'ar'
                ? getSelectedItemWidget(AppLocalizations.of(context)!.arabic)
                : getInSelectedItemWidget(AppLocalizations.of(context)!.arabic),
          ),
        ],
      ),
    );
  }

  Widget getSelectedItemWidget(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.primarylightcolor),
        ),
        Icon(Icons.check, color: AppColors.primarylightcolor, size: 35),
      ],
    );
  }

  Widget getInSelectedItemWidget(String text) {
    return Text(text, style: Theme.of(context).textTheme.bodySmall);
  }
}
