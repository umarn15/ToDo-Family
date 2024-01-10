import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';

String generateToken() {
  var random = Random.secure();
  var values = List<int>.generate(16, (i) => random.nextInt(256));
  var bytes = Uint8List.fromList(values);
  var base64 = base64Url.encode(bytes);
  return base64.substring(0, 6);
}