// Александр Юрьевич Черников • Flutter • ДЗ 6
import 'package:flutter/material.dart';
import 'catalog_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'fish_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options:DefaultFirebaseOptions.currentPlatform);
  } on UnsupportedError {
    runApp(const MaterialApp(home:Scaffold(body:Center(child:Text(
      'Сначала подключите проект через flutterfire configure.')))));
    return;
  }
  runApp(MaterialApp(debugShowCheckedModeBanner:false,
    theme:ThemeData(colorSchemeSeed:Colors.teal,useMaterial3:true),
    home:StreamBuilder<User?>(
      stream:FirebaseAuth.instance.authStateChanges(),
      builder:(context,s){
        if(s.connectionState==ConnectionState.waiting)return const Scaffold(body:Center(child:CircularProgressIndicator()));
        if(!s.hasData)return const Login();
        return BlocProvider(key:ValueKey(s.data!.uid),create:(_)=>FishCubit()..load(),child:const CatalogScreen());
      })));
}
