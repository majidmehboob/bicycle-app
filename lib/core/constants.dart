import 'package:flutter/material.dart';

class ConstantColors {
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  static const Color bgColor = Color(0xFF242C3B);

  static const Color primaryGradient1 = Color(0xFF37B6E9);
  static const Color secondaryGradient2 = Color(0xFF4B4CED);
  static const Color cardGradient1 = Color(0xFF353F54);
  static const Color cardGradient2 = Color(0xFF222834);
  static const Color color_34C8E8 = Color(0xFF34C8E8);
  static const Color color_4E4AF2 = Color(0xFF4E4AF2);
  static const Color color_363E51 = Color(0xFF363E51);
  static const Color color_191E26 = Color(0xFF191E26);
}

class ConstantAssets {
  static const iconFilePath = 'assets/icons/';
  static const imageFilePath = 'assets/images/';

  static const bike1 = '${imageFilePath}bike_1.png';
  static const bike2 = '${imageFilePath}bike_2.png';
  static const bike3 = '${imageFilePath}bike_3.png';
  static const bike4 = '${imageFilePath}bike_4.png';


  static const add = '${iconFilePath}add.png';
  static const back = '${iconFilePath}back.png';
  static const battery = '${iconFilePath}battery.png';
  static const bicycle = '${iconFilePath}bicycle.png';
  static const bike = '${iconFilePath}bike_o.png';
  static const cart = '${iconFilePath}cart.png';
  static const docs = '${iconFilePath}docs.png';
  static const forward = '${iconFilePath}forward.png';
  static const heart = '${iconFilePath}heart.png';
  static const helmet = '${iconFilePath}helmet.png';
  static const map = '${iconFilePath}map.png';
  static const minus = '${iconFilePath}minus.png';
  static const mountain = '${iconFilePath}mountain.png';
  static const person = '${iconFilePath}person.png';
  static const road = '${iconFilePath}road.png';
  static const search = '${iconFilePath}search.png';



}

class ConstantSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
}

class ConstantPadding {
  static EdgeInsetsGeometry padding20 =
      EdgeInsets.all(ConstantSpacing.xl);
  static EdgeInsetsGeometry padding04 =
      EdgeInsets.all(2);
}

class ConstantRadius {
  static BorderRadiusGeometry radius20 = BorderRadius.circular(ConstantSpacing.xl);
  static BorderRadiusGeometry radiusOnlyTop20 = BorderRadius.only(
      topLeft: Radius.circular(ConstantSpacing.xl),
      topRight: Radius.circular(ConstantSpacing.xl),
  );
}
