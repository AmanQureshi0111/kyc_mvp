import 'package:flutter/material.dart';
import 'document_kyc.dart';
import 'digilocker.dart';
import 'offline_queue.dart';
import 'face_auth.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KYC Bharat — Demo')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ElevatedButton(
              child: const Text('DigiLocker (webview stub)'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DigiLockerScreen())),
            ),
            SizedBox(height:12),
            ElevatedButton(
              child: const Text('Document KYC (capture)'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DocumentKYCScreen())),
            ),
            SizedBox(height:12),
            ElevatedButton(
              child: const Text('Face Auth (selfie)'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FaceAuthScreen())),
            ),
            SizedBox(height:12),
            ElevatedButton(
              child: const Text('Offline Queue'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => OfflineQueueScreen())),
            ),
          ],
        ),
      ),
    );
  }
}
