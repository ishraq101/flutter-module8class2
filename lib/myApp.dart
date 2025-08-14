import 'package:flutter/material.dart';

import 'mod8class2clone.dart';
import 'module8class2.dart';
import 'module8class3.dart';

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'This is practice 4',
      home: module8class3(),
    );
  }
}
