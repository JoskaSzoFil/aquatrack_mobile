import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:aquatrack_mobile/views/login.dart';
import 'services/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print("Handling a background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  final notificationSettings = await FirebaseMessaging.instance.requestPermission(provisional: true);
  
  if (notificationSettings.authorizationStatus == AuthorizationStatus.authorized ||
      notificationSettings.authorizationStatus == AuthorizationStatus.provisional) {
    await FirebaseMessaging.instance.subscribeToTopic('new_reports');
    print('Suscrito al tema new_reports');
  } else {
    print('Permisos de notificación no concedidos, no se pudo suscribir al tema.');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AGÜITEC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Parte superior semicircular con logo
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.5,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 236, 243, 244),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(220),
                bottomRight: Radius.circular(220),
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'images/LogoAguitec.jpg', // Asegúrate de tener este archivo
                    width: 350,
                    height: 350,
                  ),
                  const SizedBox(height: 10),                
                ],
              ),
            ),
          ),

          const SizedBox(height: 80),

          const Text(
            'Bienvenido, inicia\nsesión para continuar.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 60),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlue[300],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              elevation: 2,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
            child: const Text(
              'Iniciar sesión',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          )
        ],
      ),
    );
  }
}
