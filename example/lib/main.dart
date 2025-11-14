import 'package:flutter/material.dart';
import 'package:hetu_des/hetu_des.dart';
import 'package:hetu_script/hetu/hetu.dart';
import 'package:hetu_std/hetu_std.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final hetu = Hetu();
  hetu.init();
  HetuStdLoader.loadBindings(hetu);

  await HetuStdLoader.loadBytecodeFlutter(hetu);
  await HetuDesLoader.loadBytecodeFlutter(hetu);

  hetu.eval(r"""
    import 'module:std' as std
    import 'module:des' as des

    var { utf8, Base32 } = std
    var { DES, DESMode, DESPaddingType, codeUnits } = des

    var key = '12345678'; // 8-byte
    var message = 'Driving in from the edge of to';
    var encrypted: List<int> = [];
    var decrypted: List<int> = [];
    var iv = [1, 2, 3, 4, 5, 6, 7, 8];

    print('key: ${key}');
    print('message: ${message}');

    var desECBPKCS5 = DES(
      key: codeUnits(key),
      mode: DESMode.ECB,
      paddingType: DESPaddingType.PKCS5,
    );
    encrypted = desECBPKCS5.encrypt(codeUnits(message));
    decrypted = desECBPKCS5.decrypt(encrypted);
    print('DES mode: ECB');

    print('encrypted : ${encrypted}');
    print('decrypted : ${decrypted}');
    print('encrypted (base32): ${Base32.encode(encrypted)}');
    print('decrypted (utf8): ${utf8.decode(decrypted)}');
  """);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Hello World!'),
        ),
      ),
    );
  }
}
