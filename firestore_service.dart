import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Collections:
  // users, chats, groups, calls

  CollectionReference get users => _db.collection('users');
  CollectionReference get chats => _db.collection('chats'); // 1:1 chats by chatId
  CollectionReference get groups => _db.collection('groups'); // group metadata
  CollectionReference get messages => _db.collection('messages'); // optional central store

  // Example: send message to a chat
  Future<void> sendMessage(String chatId, Map<String,dynamic> message) async {
    await chats.doc(chatId).collection('messages').add(message);
  }

  Stream<QuerySnapshot> messagesStream(String chatId) {
    return chats.doc(chatId).collection('messages').orderBy('timestamp', descending: true).snapshots();
  }
}
