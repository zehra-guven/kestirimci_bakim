import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/machine.dart';

Future<List<Machine>> loadMachines() async {
  final jsonString =
      await rootBundle.loadString('assets/data/machines.json');
  final List data = json.decode(jsonString);
  return data.map((e) => Machine.fromJson(e)).toList();
}
