import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void log(dynamic value) {
  if (kIsWeb) {
    return debugPrint(value.toString());
  }
  // ignore: avoid_print
  print(
    "$value ${RegExp(r'\(.*\)').stringMatch(StackTrace.current.toString().split('\n')[1]) ?? ''}",
  );
}
