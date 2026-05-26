import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/provider/my_auth_provider.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:notes_app/screens/utils/routes.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final navigatorKey = GlobalKey<NavigatorState>();

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());

}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {


    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>MyAuthProvider(),lazy: false,),
        ChangeNotifierProvider(create: (context)=>NotesProvider())
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        scaffoldMessengerKey: scaffoldMessengerKey,
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.indigo,
                  padding: EdgeInsets.all(20),
                )
            )
        ),
        routes: RouteHelper.routes(),
        onGenerateRoute:(settings) => RouteHelper.onGenerateRoutes(settings),
      ),
    );
  }
}


