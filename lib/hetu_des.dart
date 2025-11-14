import 'dart:io';

import 'package:flutter/services.dart';
import 'package:hetu_script/hetu/hetu.dart';
import 'package:path/path.dart';

abstract class HetuDesLoader {
  static Future<void> loadBytecodePureDart(
    Hetu hetu,
    String packagePath,
  ) async {
    final byteCodeFile = File(
      join(packagePath, 'lib/assets/bytecode/des.out'),
    );
    final byteCode = await byteCodeFile.readAsBytes();

    hetu.loadBytecode(bytes: byteCode, moduleName: 'des');
  }

  /// Loads the bytecode for the OTP utility from the Flutter asset bundle.
  /// Add following to your `pubspec.yaml`:
  /// 
  /// ```yaml
  /// flutter:
  ///   assets:
  ///     - packages/hetu_des/assets/bytecode/des.out
  /// ```
  static Future<void> loadBytecodeFlutter(Hetu hetu) async {
    final byteCodeFile = await rootBundle.load(
      'packages/hetu_des/assets/bytecode/des.out',
    );
    final byteCode = byteCodeFile.buffer.asUint8List();

    hetu.loadBytecode(bytes: byteCode, moduleName: 'des');
  }
}
