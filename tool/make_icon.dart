// ignore_for_file: avoid_print

import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

const appIcon = 'ios/Runner/Assets.xcassets/AppIcon.appiconset';

const outputs = {
  'assets/icon/icon.png': 1024,
  '$appIcon/Icon-App-1024x1024@1x.png': 1024,
  'web/icons/Icon-192.png': 192,
  'web/icons/Icon-512.png': 512,
  'web/icons/Icon-maskable-192.png': 192,
  'web/icons/Icon-maskable-512.png': 512,
  'web/favicon.png': 32,
  'android/app/src/main/res/mipmap-mdpi/ic_launcher.png': 48,
  'android/app/src/main/res/mipmap-hdpi/ic_launcher.png': 72,
  'android/app/src/main/res/mipmap-xhdpi/ic_launcher.png': 96,
  'android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png': 144,
  'android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png': 192,
};

const teal = [0x00, 0x89, 0x7B];
const white = [0xFF, 0xFF, 0xFF];

void main() {
  for (final MapEntry(key: path, value: size) in outputs.entries) {
    File(path)
      ..createSync(recursive: true)
      ..writeAsBytesSync(encodePng(drawIcon(size), size));
    print('$path ($size x $size)');
  }
}

Uint8List drawIcon(int size) {
  final pixels = Uint8List(size * size * 3);
  final check = [
    Point(0.35 * size, 0.52 * size),
    Point(0.46 * size, 0.63 * size),
    Point(0.67 * size, 0.40 * size),
  ];
  final center = Point(size / 2, size / 2);
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      final p = Point(x + 0.5, y + 0.5);
      final circle = coverage(0.36 * size - p.distanceTo(center));
      final line = min(
        distanceToSegment(p, check[0], check[1]),
        distanceToSegment(p, check[1], check[2]),
      );
      final mark = coverage(0.045 * size - line);
      final i = (y * size + x) * 3;
      for (var c = 0; c < 3; c++) {
        final background = teal[c] * (1.1 - 0.2 * y / size);
        final disc = mix(background, white[c].toDouble(), circle);
        pixels[i + c] = mix(
          disc,
          teal[c].toDouble(),
          mark,
        ).round().clamp(0, 255);
      }
    }
  }
  return pixels;
}

double coverage(double inside) => inside.clamp(-0.5, 0.5) + 0.5;

double mix(double a, double b, double t) => a + (b - a) * t;

double distanceToSegment(
  Point<double> p,
  Point<double> a,
  Point<double> b,
) {
  final ab = b - a;
  final t =
      ((p - a).x * ab.x + (p - a).y * ab.y) /
      (ab.x * ab.x + ab.y * ab.y);
  final closest = a + ab * t.clamp(0.0, 1.0);
  return p.distanceTo(closest);
}

Uint8List encodePng(Uint8List rgb, int size) {
  final raw = BytesBuilder();
  for (var y = 0; y < size; y++) {
    raw.addByte(0);
    raw.add(rgb.sublist(y * size * 3, (y + 1) * size * 3));
  }
  final header = ByteData(13)
    ..setUint32(0, size)
    ..setUint32(4, size)
    ..setUint8(8, 8)
    ..setUint8(9, 2);
  return (BytesBuilder()
        ..add([137, 80, 78, 71, 13, 10, 26, 10])
        ..add(chunk('IHDR', header.buffer.asUint8List()))
        ..add(chunk('IDAT', zlib.encode(raw.takeBytes())))
        ..add(chunk('IEND', [])))
      .takeBytes();
}

List<int> chunk(String type, List<int> data) {
  final body = [...type.codeUnits, ...data];
  final length = ByteData(4)..setUint32(0, data.length);
  final crc = ByteData(4)..setUint32(0, crc32(body));
  return [
    ...length.buffer.asUint8List(),
    ...body,
    ...crc.buffer.asUint8List(),
  ];
}

int crc32(List<int> bytes) {
  var crc = 0xFFFFFFFF;
  for (final byte in bytes) {
    crc ^= byte;
    for (var k = 0; k < 8; k++) {
      crc = crc & 1 == 1 ? (crc >> 1) ^ 0xEDB88320 : crc >> 1;
    }
  }
  return crc ^ 0xFFFFFFFF;
}
