import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatPage extends StatelessWidget {
  final TextEditingController txtMessage = TextEditingController();

  final chats = FirebaseFirestore.instance.collection('chat');
  final user = FirebaseAuth.instance.currentUser;

  Future onSendMessage() async {
    await chats.add({
      "message": txtMessage.text,
      "uid": user!.uid,
      "username": user!.displayName,
      "timestamp": FieldValue.serverTimestamp(),
    });

    txtMessage.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chat"),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
            icon: Icon(Icons.logout_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: chats.orderBy('timestamp').snapshots(),
              builder: (_, snapshot) {
                if (!snapshot.hasData) return Text("Loading...");

                final docs = snapshot.data!.docs;

                return ListView(
                  children: [
                    for(var doc in docs)
                    ListTile(
                      leading: CircleAvatar(),
                      title: Text(doc['username'] ?? 'User'),
                      subtitle: Text(doc['message']),
                    ),
                  ],
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: Colors.white),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: TextField(
                      controller: txtMessage,
                      decoration: InputDecoration(
                        hintText: "Digite uma mensagem...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.blue),
                  onPressed: onSendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
