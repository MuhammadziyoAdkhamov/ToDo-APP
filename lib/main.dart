import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:todo/sahifalar/birinchi_sahifa.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('mybox'); // MUHIM: await

  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BirinchiSahifa(),
    ),
  );
}
