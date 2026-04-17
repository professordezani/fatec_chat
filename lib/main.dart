import 'package:flutter/material.dart';
import 'app.dart';
import 'package:firebase_core/firebase_core.dart';

const firebaseConfig = FirebaseOptions(
  apiKey: "AIzaSyA4YB_jGD0lvp6qNZZ66PVpFXk_Ntzsl-A",
  authDomain: "fatec-chat-ab26c.firebaseapp.com",
  projectId: "fatec-chat-ab26c",
  storageBucket: "fatec-chat-ab26c.firebasestorage.app",
  messagingSenderId: "1048810853281",
  appId: "1:1048810853281:web:2bd6169f5b4e500241f1e0",
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: firebaseConfig);
  runApp(const App());
}
