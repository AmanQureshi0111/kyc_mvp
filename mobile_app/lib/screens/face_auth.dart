import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_app/services/api_service.dart';

class FaceAuthScreen extends StatefulWidget {
  @override
  _FaceAuthScreenState createState() => _FaceAuthScreenState();
}

class _FaceAuthScreenState extends State<FaceAuthScreen> {
  XFile? selfie;
  bool loading = false;

  Future<void> captureSelfie() async {
    final p = ImagePicker();
    final img = await p.pickImage(source: ImageSource.camera, imageQuality: 80);
    if (img == null) return;
    setState(() => selfie = img);
    setState(() => loading = true);
    final res = await ApiService.faceMatch(img.path, null);
    setState(() => loading = false);
    if (res['success']) {
      showDialog(context: context, builder: (_) => AlertDialog(title: Text('Face Match'), content: Text('Match: ${res['result']['match']} Confidence: ${res['result']['confidence']}')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Face match failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Face Auth')),
      body: Center(
        child: Column(
          children: [
            SizedBox(height:20),
            ElevatedButton(onPressed: captureSelfie, child: const Text('Capture Selfie')),
            SizedBox(height:20),
            if (selfie != null) Image.file(File(selfie!.path), height: 300),
            if (loading) CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}
