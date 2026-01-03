import 'package:Chatting/firebase_options.dart';
import 'package:Chatting/pages/chat_page.dart';
import 'package:Chatting/pages/logain_page.dart';
import 'package:Chatting/pages/register_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // ✅ use your generated options
  );
  runApp(const Chatting());
}

class Chatting extends StatelessWidget {
  const Chatting({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        LoginPage.id: (context) => LoginPage(),
        RegisterPage.id: (context) => RegisterPage(),
        ChatPage.id : (context) => ChatPage(),
      },
      initialRoute: LoginPage.id,
    );
  }
}
