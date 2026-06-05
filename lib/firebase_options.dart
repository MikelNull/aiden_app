import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return android;
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCHUCK70rA4LurCHyBcuyCPLLMwXgK0Eac',
    appId: '1:623968709509:android:3663e055cda1f424c5f2ec',
    messagingSenderId: '623968709509',
    projectId: 'aiden-app-cb56f',
    storageBucket: 'aiden-app-cb56f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCHUCK70rA4LurCHyBcuyCPLLMwXgK0Eac',
    appId: '1:623968709509:ios:0000000000000000000000',
    messagingSenderId: '623968709509',
    projectId: 'aiden-app-cb56f',
    storageBucket: 'aiden-app-cb56f.firebasestorage.app',
    iosBundleId: 'com.example.aidenApp',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCHUCK70rA4LurCHyBcuyCPLLMwXgK0Eac',
    appId: '1:623968709509:web:0000000000000000000000',
    messagingSenderId: '623968709509',
    projectId: 'aiden-app-cb56f',
    storageBucket: 'aiden-app-cb56f.firebasestorage.app',
  );
}
