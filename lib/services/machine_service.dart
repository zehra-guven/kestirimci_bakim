import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/machine.dart';

class MachineService {
  static Future<List<Machine>> loadMachines() async {
    final jsonString =
        await rootBundle.loadString('assets/data/machines.json');

    final List decoded = json.decode(jsonString);

    return decoded.map((e) => Machine.fromJson(e)).toList();
  }
}
