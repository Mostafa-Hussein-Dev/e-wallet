import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart'; // Add path_provider dependency if not already included

import '././presentation/resources/icons.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Create the output directory
  final directory = Directory('exported_icons');
  if (!directory.existsSync()) {
    directory.createSync();
  }

  // Iterate over the icons and export them with their corresponding names
  for (int i = 0; i < AppIcons.icons.length; i++) {
    final icon = AppIcons.icons[i];
    final iconName = AppIcons.iconLabels[i];
    await exportIconAsPng(icon, iconName, directory);
  }

  print('Icons exported to ${directory.absolute.path}');
}

Future<void> exportIconAsPng(IconData iconData, String iconName, Directory directory) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, 256, 256));
  final paint = Paint()..color = Colors.black;

  // Draw the icon on the canvas
  final textPainter = TextPainter(
    text: TextSpan(
      text: String.fromCharCode(iconData.codePoint),
      style: TextStyle(
        fontSize: 128.0,
        fontFamily: iconData.fontFamily,
        color: Colors.black,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();

  textPainter.paint(canvas, Offset(64, 64)); // Center the icon

  final picture = recorder.endRecording();
  final image = await picture.toImage(256, 256);

  // Convert the image to PNG bytes
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

  // Save the PNG with the icon's name
  final file = File('${directory.path}/$iconName.png');
  await file.writeAsBytes(byteData!.buffer.asUint8List());
}
