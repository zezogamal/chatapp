import 'package:chatapp/screens/chat_screen.dart';
import 'package:chatapp/screens/sign_in_screen.dart';
import 'package:chatapp/screens/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
  runApp( chatapp());
}

class chatapp extends StatelessWidget {
  const chatapp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        SignInScreen.id : (context) => SignInScreen(),
        SignUpScreen.id : (context) => SignUpScreen(),
        ChatScreen.id : (context) => ChatScreen(),
      },
      debugShowCheckedModeBanner: false,
      initialRoute: "SignInScreen",
    );
  }
}
