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
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBP1WgEx5zzCHZo7yhB06Cl2otgTzn84vs',
    appId: '1:1034181961537:web:bfee9e8624dd82f3a9a3c0',
    messagingSenderId: '1034181961537',
    projectId: 'saborcasa-app',
    authDomain: 'saborcasa-app.firebaseapp.com',
    storageBucket: 'saborcasa-app.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAlb4Aitj2ObMtBe50omQPAy1DdYqFdWDA',
    appId: '1:1034181961537:ios:88e223fcd042c1b0a9a3c0',
    messagingSenderId: '1034181961537',
    projectId: 'saborcasa-app',
    storageBucket: 'saborcasa-app.firebasestorage.app',
    iosBundleId: 'com.example.saborcasa',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBP1WgEx5zzCHZo7yhB06Cl2otgTzn84vs',
    appId: '1:1034181961537:web:bf49c953450e09e4a9a3c0',
    messagingSenderId: '1034181961537',
    projectId: 'saborcasa-app',
    authDomain: 'saborcasa-app.firebaseapp.com',
    storageBucket: 'saborcasa-app.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAlb4Aitj2ObMtBe50omQPAy1DdYqFdWDA',
    appId: '1:1034181961537:ios:88e223fcd042c1b0a9a3c0',
    messagingSenderId: '1034181961537',
    projectId: 'saborcasa-app',
    storageBucket: 'saborcasa-app.firebasestorage.app',
    iosBundleId: 'com.example.saborcasa',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCjwwgNr6Ld9FaU0bbNWTsSG81ZZo5Q0cc',
    appId: '1:1034181961537:android:a6519b7567453915a9a3c0',
    messagingSenderId: '1034181961537',
    projectId: 'saborcasa-app',
    storageBucket: 'saborcasa-app.firebasestorage.app',
  );

}