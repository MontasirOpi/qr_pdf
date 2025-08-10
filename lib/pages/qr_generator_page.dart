import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:barcode_widget/barcode_widget.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class QrGeneratorPage extends StatefulWidget {
  const QrGeneratorPage({super.key});

  @override
  _QrGeneratorPageState createState() => _QrGeneratorPageState();
}

class _QrGeneratorPageState extends State<QrGeneratorPage> {
  String inputText = "";
  String qrData = "Hello World";
  ScreenshotController screenshotController = ScreenshotController();

  Future<void> _saveQR() async {
    // Request permission
    var status = await Permission.storage.request();

    if (status.isGranted) {
      final Uint8List? imageBytes = await screenshotController
          .capture(delay: const Duration(milliseconds: 200));

      if (imageBytes != null) {
        // Save to Downloads folder
        Directory? downloadsDir;
        if (Platform.isAndroid) {
          downloadsDir = Directory("/storage/emulated/0/Download");
        } else if (Platform.isIOS) {
          downloadsDir =
              await getApplicationDocumentsDirectory(); // iOS fallback
        }

        if (downloadsDir != null) {
          final String path =
              "${downloadsDir.path}/qr_${DateTime.now().millisecondsSinceEpoch}.png";
          final File file = File(path);
          await file.writeAsBytes(imageBytes);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("QR Code saved at: $path")),
          );
        }
      }
    } else if (status.isPermanentlyDenied) {
      openAppSettings(); // Redirect user to enable manually
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Storage permission denied")),
      );
    }
  }

  void _generateQR() {
    setState(() {
      qrData = inputText.isEmpty ? "Hello World" : inputText;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("QR Generator"))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: "Enter text to generate QR",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => inputText = val,
            ),
            const SizedBox(height: 20),

            // QR Preview
            Screenshot(
              controller: screenshotController,
              child: Container(
                color: Colors.white, // Always white background for contrast
                padding: const EdgeInsets.all(8),
                child: BarcodeWidget(
                  barcode: Barcode.qrCode(),
                  data: qrData,
                  width: 200,
                  height: 200,
                  color: Colors.black, // Always black QR
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.qr_code),
                  label: const Text("Generate"),
                  onPressed: _generateQR,
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  icon: const Icon(Icons.download),
                  label: const Text("Download"),
                  onPressed: _saveQR,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
