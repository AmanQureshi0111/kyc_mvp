import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_app/services/api_service.dart';
import 'package:mobile_app/services/storage_service.dart';

class DocumentKYCScreen extends StatefulWidget {
  @override
  _DocumentKYCScreenState createState() => _DocumentKYCScreenState();
}

class _DocumentKYCScreenState extends State<DocumentKYCScreen> {
  XFile? _image;
  bool _uploading = false;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final img = await picker.pickImage(source: ImageSource.camera, imageQuality: 80);
    if (img == null) return;
    setState(() => _image = img);

    // Save pending and attempt upload
    final saved = await StorageService.savePending('document', img.path);
    if (saved) {
      // try immediate upload
      _attemptUpload(img.path);
    }
  }

  Future<void> _attemptUpload(String path) async {
    setState(() => _uploading = true);
    final result = await ApiService.uploadDocument(path);
    setState(() => _uploading = false);
    if (result['success'] == true) {
      // mark uploaded in DB
      await StorageService.markDone(path);
      showDialog(context: context, builder: (_) => AlertDialog(title: Text('Uploaded'), content: Text('OCR: ${result['ocr']['name']}')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload deferred: offline or failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Document KYC')),
      body: Center(
        child: Column(
          children: [
            SizedBox(height:20),
            ElevatedButton(onPressed: pickImage, child: const Text('Capture Document')),
            SizedBox(height:20),
            if (_image != null) Image.file(File(_image!.path), height: 300),
            if (_uploading) Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator())
          ],
        ),
      ),
    );
  }
}
