import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:notes/core/appbinding.dart';
import 'package:notes/firebase_options.dart';
import 'package:notes/view/screens/addnotes.dart';
import 'package:notes/view/screens/editnote.dart';
import 'package:notes/view/screens/homescreen.dart';
import 'package:notes/view/screens/loginescreen.dart';
import 'package:notes/view/screens/notecontent.dart';
import 'package:notes/view/screens/signupscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = FirebaseAuth.instance.currentUser != null;
    return GetMaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.orange,
          elevation: 3,
          shadowColor: Colors.black,
        ),
      ),
      initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      initialRoute: isLoggedIn ? "/homepage" : "/login",
      getPages: [
        GetPage(name: "/login", page: () => LoginScreen()),
        GetPage(name: "/signup", page: () => SignUpScreen()),
        GetPage(name: "/homepage", page: () => HomePage()),
        GetPage(name: "/addelement", page: () => AddNotes()),
        GetPage(name: "/editnote", page: () => EditNote()),
        GetPage(name: "/notecontent", page: () => NoteContent()),
      ],
    );
  }
}
