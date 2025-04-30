import 'package:cleaner/pages/Screen12.dart';
import 'package:cleaner/pages/Screen17.dart';
import 'package:cleaner/pages/Screen2.dart';
import 'package:cleaner/pages/Screen1.dart';
import 'package:flutter/material.dart';

void main () {
  runApp(MaterialApp(
    home: WelcomePage(),
    debugShowCheckedModeBanner: false,
    routes: {
      '/storageBoost': (context) => const StorageBoostPage(),
      '/screen17': (context) => const SuccessfullyCleanedPage(),
      '/screen12': (context) => const BoostPhoneDashboard(),
    },
  ));
}
