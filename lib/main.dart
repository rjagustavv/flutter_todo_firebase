import 'package:camera/camera.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_todo_firebase/auth/login_screen.dart';
import 'package:flutter_todo_firebase/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_todo_firebase/screen/camera_screen.dart';
import 'package:flutter_todo_firebase/screen/home_screen.dart';
import 'package:permission_handler/permission_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔒 Cegah Firebase diinisialisasi dua kali
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  // Minta izin kamera
  await Permission.camera.request();

  // Ambil kamera pertama
  final cameras = await availableCameras();
  final firstCamera = cameras.first;

  runApp(MyApp(camera: firstCamera));
}


class MyApp extends StatelessWidget {
  final CameraDescription camera;
  MyApp({super.key, required this.camera});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return HomeScreen();
          } else {
            return CameraScreen(camera: camera);
          }
        },
      ),
    );
  }
}
