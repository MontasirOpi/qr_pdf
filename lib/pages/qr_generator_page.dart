import 'package:flutter/material.dart';
import 'package:barcode_widget/barcode_widget.dart';

class QrGeneratorPage extends StatefulWidget {
  @override
  _QrGeneratorPageState createState() => _QrGeneratorPageState();
}

class _QrGeneratorPageState extends State<QrGeneratorPage> {
  String data = "Hello World";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("QR Generator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: "Enter text",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => data = val),
            ),
            const SizedBox(height: 20),
            BarcodeWidget(
              barcode: Barcode.qrCode(),
              data: data,
              width: 200,
              height: 200,
            ),
          ],
        ),
      ),
    );
  }
}
