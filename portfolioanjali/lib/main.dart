import 'package:flutter/material.dart';
import 'package:portfolioanjali/experience.dart';
import 'package:portfolioanjali/home.dart';
import 'package:portfolioanjali/about.dart';
import 'package:portfolioanjali/project.dart';
import 'package:portfolioanjali/intro.dart';


void main() {
  runApp(MaterialApp(
    initialRoute: 'intro',
    debugShowCheckedModeBanner: false,
    routes: {
      'home':(context) =>MyHome(),
      'about':(context) =>MyAbout(),
      'intro':(context) =>MyIntro(),
      'experience':(context)=>MyExperience(),
      'project':(context)=>MyProject(),
    },
  ));
}

