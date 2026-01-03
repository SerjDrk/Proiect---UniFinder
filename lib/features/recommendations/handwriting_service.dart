import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_mlkit_digital_ink_recognition/google_mlkit_digital_ink_recognition.dart' as ink;
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class HandwritingService {
  HandwritingService({ink.DigitalInkRecognizer? recognizer, TextRecognizer? textRecognizer})
      : _recognizer = recognizer ??
            ink.DigitalInkRecognizer(
              languageCode: 'en-US',
            ),
        _textRecognizer = textRecognizer ?? TextRecognizer();

  final ink.DigitalInkRecognizer _recognizer;
  final TextRecognizer _textRecognizer;

  Future<String?> recognizeInk(List<ink.Stroke> strokes) async {
    try {
      final status = await Permission.camera.request();
      if (!status.isGranted && status.isDenied) return null;
      final documentInk = ink.Ink()..strokes = strokes;
      final candidates = await _recognizer.recognize(documentInk);
      return candidates.isNotEmpty ? candidates.first.text : null;
    } catch (_) {
      return null;
    }
  }

  Future<String?> recognizeTextFromImage(ImageSource source) async {
    final picker = ImagePicker();
    try {
      final permission = await _ensurePermission(source);
      if (!permission) return null;
      final image = await picker.pickImage(source: source, maxWidth: 1024);
      if (image == null) return null;
      final inputImage = InputImage.fromFile(File(image.path));
      final result = await _textRecognizer.processImage(inputImage);
      return result.text;
    } catch (_) {
      return null;
    }
  }

  Future<bool> _ensurePermission(ImageSource source) async {
    if (source == ImageSource.camera) {
      final status = await Permission.camera.request();
      return status.isGranted;
    }
    if (Platform.isAndroid || Platform.isIOS) {
      final status = await Permission.photos.request();
      return status.isGranted;
    }
    return true;
  }
}

class HandwritingCanvas extends StatefulWidget {
  const HandwritingCanvas({super.key, required this.onRecognized});

  final ValueChanged<String> onRecognized;

  @override
  State<HandwritingCanvas> createState() => _HandwritingCanvasState();
}

class _HandwritingCanvasState extends State<HandwritingCanvas> {
  final List<ink.Stroke> _strokes = [];
  ink.Stroke _current = ink.Stroke();
  final HandwritingService _service = HandwritingService();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 240,
          child: GestureDetector(
            onPanStart: (details) {
              setState(() {
                _current = ink.Stroke()
                  ..points = [
                    ink.StrokePoint(
                      x: details.localPosition.dx,
                      y: details.localPosition.dy,
                      t: DateTime.now().millisecondsSinceEpoch,
                    ),
                  ];
                _strokes.add(_current);
              });
            },
            onPanUpdate: (details) {
              setState(
                () => _current.points.add(
                  ink.StrokePoint(
                    x: details.localPosition.dx,
                    y: details.localPosition.dy,
                    t: DateTime.now().millisecondsSinceEpoch,
                  ),
                ),
              );
            },
            child: CustomPaint(
              painter: _InkPainter(strokes: _strokes),
              child: Container(
                decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            TextButton.icon(
              onPressed: () => setState(() {
                _strokes.clear();
              }),
              icon: const Icon(Icons.undo),
              label: const Text('Sterge'),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: () async {
                final text = await _service.recognizeInk(_strokes);
                if (text != null && context.mounted) {
                  widget.onRecognized(text);
                  Navigator.of(context).pop();
                }
              },
              icon: const Icon(Icons.check),
              label: const Text('Recunoaste'),
            )
          ],
        )
      ],
    );
  }
}

class _InkPainter extends CustomPainter {
  _InkPainter({required this.strokes});
  final List<ink.Stroke> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (final stroke in strokes) {
      for (var i = 0; i < stroke.points.length - 1; i++) {
        final p1 = Offset(stroke.points[i].x, stroke.points[i].y);
        final p2 = Offset(stroke.points[i + 1].x, stroke.points[i + 1].y);
        canvas.drawLine(p1, p2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
