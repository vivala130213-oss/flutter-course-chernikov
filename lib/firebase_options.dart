import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    if (defaultTargetPlatform == TargetPlatform.android) return android;
    throw UnsupportedError('Выберите Web или Android.');
  }

  static const web = FirebaseOptions(
    apiKey: 'AIzaSyAEL0hIAQnG1ngvS2a8X_1ef_dDzoJhzd4',
    appId: '1:487753572738:web:e2489f15d3b87f24aeef9b',
    projectId: 'innofish-chernikov',
    messagingSenderId: '487753572738',
    storageBucket: 'innofish-chernikov.firebasestorage.app',
    authDomain: 'innofish-chernikov.firebaseapp.com',
  );
  static const android = FirebaseOptions(
    apiKey: 'AIzaSyAEL0hIAQnG1ngvS2a8X_1ef_dDzoJhzd4',
    appId: '1:487753572738:android:50de5b132b455028aeef9b',
    projectId: 'innofish-chernikov',
    messagingSenderId: '487753572738',
    storageBucket: 'innofish-chernikov.firebasestorage.app',
  );
}
