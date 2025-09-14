import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_shop/consts/theme_data.dart';
import 'package:smart_shop/firebase_options.dart';
import 'package:smart_shop/provider/theme_provider.dart';
import 'package:smart_shop/root_screen.dart';
import 'package:smart_shop/screens/auth/login_screen.dart';
import 'package:smart_shop/screens/auth/signup_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(

      providers: [


        ChangeNotifierProvider(create: (_){
          return ThemeProvider();
        }        
        )
      ],

      child: Consumer<ThemeProvider>(
        builder: (context,themeProvider,child) {
          return MaterialApp(
            title: 'Duka Yetu',
            theme: Styles.themeData(isDarkTheme: themeProvider.getIsDarkTheme, context: context),
            initialRoute: FirebaseAuth.instance.currentUser == null?'/login':'/login',
            routes: {
              '/login':(context) => const LoginScreen (),
              '/signup':(context) => const RegisterScreen(),
              '/root':(context) => const RootScreen(),
            },
           // home: RegisterScreen()
            );
        }
      ),
    );
  }
}
