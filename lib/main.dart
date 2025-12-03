import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quranapp/material.dart';
import 'package:quranapp/provider/addconfigprovider.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) => AppConfigProvider(),
      child: MyApp())
  );
}
