## Hetu DES and DES3 

A pure DES and DES3 encryption library written in Hetu Script (depends on hetu_std)

Includes following modules:

- DES
- DES3

### Installation

Just add the dependency using pub get:

```
$ flutter pub add hetu_des hetu_std hetu_script
```

### Usage

To load the bindings we provide a `HetuDesLoader` collection.

```dart
import 'package:hetu_script/hetu_script.dart';
import 'package:hetu_std/hetu_std.dart';
import 'package:hetu_des/hetu_des.dart';

void main() async {
  final hetu = Hetu();
  hetu.init();
  HetuStdLoader.loadBindings(hetu);
  // Loading hetu_std
  await HetuStdLoader.loadBytecodePureDart(
    hetu,
    "~/.pub-cache/hosted/pub.dev/hetu_std-0.1.0",
  );
  await HetuDesLoader.loadBytecodePureDart(
    hetu,
    "~/.pub-cache/hosted/pub.dev/hetu_des-0.1.0",
  );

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
}
```

For Flutter usage:

First add the package assets in your `pubspec.yaml`

```yaml
flutter:
  assets:
    - packages/hetu_std/assets/bytecode/std.out
    - packages/hetu_des/assets/bytecode/des.out
```

Then you can just load it using the helper method that we provide:
```dart
import 'package:hetu_script/hetu_script.dart';
import 'package:hetu_std/hetu_std.dart';
import 'package:hetu_des/hetu_des.dart';

void main() async {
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
}
```