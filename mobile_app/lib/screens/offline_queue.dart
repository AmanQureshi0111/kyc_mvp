import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mobile_app/services/storage_service.dart';
import 'package:mobile_app/services/api_service.dart';

class OfflineQueueScreen extends StatefulWidget {
  @override
  _OfflineQueueScreenState createState() => _OfflineQueueScreenState();
}

class _OfflineQueueScreenState extends State<OfflineQueueScreen> {
  List<Map<String, dynamic>> items = [];

  void load() async {
    items = await StorageService.getPending();
    setState((){});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> retry(String path) async {
    final res = await ApiService.uploadDocument(path);
    if (res['success']) {
      await StorageService.markDone(path);
      load();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Uploaded')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Still offline / failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offline Queue')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) {
          final it = items[i];
          return ListTile(
            leading: it['type'] == 'document' ? Icon(Icons.document_scanner) : Icon(Icons.image),
            title: Text(it['file_path'].split('/').last),
            subtitle: Text(it['status']),
            trailing: ElevatedButton(onPressed: () => retry(it['file_path']), child: Text('Retry')),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ImageViewer(it['file_path']))),
          );
        },
      ),
    );
  }
}

class ImageViewer extends StatelessWidget {
  final String path;
  ImageViewer(this.path);
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(), body: Center(child: Image.file(File(path))));
}
