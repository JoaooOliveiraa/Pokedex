import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAoo39HJxRuZP1y_5tx0i2fqXWFdEK8omI',
    authDomain: 'pokedex-Joao-vitor.firebaseapp.com',
    projectId: 'pokedex-joao-vitor',
    storageBucket: 'pokedex-joao-vitor.appspot.com',
    messagingSenderId: '755802523971',
    appId: '1:755802523971:web:130b472ed2a6da1fb6c7f6',
  );
}