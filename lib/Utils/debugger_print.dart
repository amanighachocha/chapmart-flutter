import 'dart:developer';

import 'package:flutter/foundation.dart';

void debuggerPrint(String message) {
  if (kDebugMode) {
    log(message);
  }
}
