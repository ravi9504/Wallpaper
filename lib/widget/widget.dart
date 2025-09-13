import 'package:flutter/material.dart';
Widget brandName() {
  return const Row(
    mainAxisAlignment: MainAxisAlignment.center,

    children: <Widget>[
      Text(
        "Wallpaper",
        style: TextStyle(color: Colors.black,fontSize: 26, fontWeight: FontWeight.w900,fontFamily: 'Overpass'),
      ),
      Text(
        "portal",
        style: TextStyle(color: Colors.blue,fontSize: 18, fontWeight: FontWeight.bold,fontFamily: 'Overpass'),
      )
    ],
  );
}

