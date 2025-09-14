import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = Uuid();

  Future<String> uploadFile(File file, String pathPrefix) async {
    final name = '${_uuid.v4()}_${DateTime.now().millisecondsSinceEpoch}';
    final ref = _storage.ref().child('$pathPrefix/$name');
    final task = await ref.putFile(file);
    return await task.ref.getDownloadURL();
  }
}
