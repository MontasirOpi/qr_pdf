import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../widgets/custom_button.dart';
import 'dart:io';

class PdfReaderPage extends StatefulWidget {
  const PdfReaderPage({super.key});

  @override
  _PdfReaderPageState createState() => _PdfReaderPageState();
}

class _PdfReaderPageState extends State<PdfReaderPage> {
  File? file;

  Future<void> pickPDF() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null) {
      setState(() {
        file = File(result.files.single.path!);
      });
    }
  }

  Future<bool> _onWillPop() async {
    if (file != null) {
      // If PDF is open, close PDF view instead of app
      setState(() {
        file = null;
      });
      return false; // Prevents app from closing
    }
    return true; // Allow app to close normally
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(title: const Text("PDF Reader"), centerTitle: true),
        body: file == null
            ? Center(
                child: CustomButton(
                  text: "Pick PDF",
                  onPressed: pickPDF,
                ),
              )
            : SfPdfViewer.file(file!),
      ),
    );
  }
}
