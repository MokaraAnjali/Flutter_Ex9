import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyCAd-xD97g_gxQLKqqQB2-xshC8yOidyXo',
    appId: '1:608220966228:web:770d92ad275f0b2d19acc1', // Placeholder - add web app in Firebase console for correct appId
    messagingSenderId: '608220966228',
    projectId: 'productmangement-80cab',
    authDomain: 'productmangement-80cab.firebaseapp.com',
    storageBucket: 'productmangement-80cab.firebasestorage.app',
    measurementId: 'G-XXXXXXXXXX', // Placeholder - add if using Analytics
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCAd-xD97g_gxQLKqqQB2-xshC8yOidyXo',
    appId: '1:608220966228:android:770d92ad275f0b2d19acc1',
    messagingSenderId: '608220966228',
    projectId: 'productmangement-80cab',
    storageBucket: 'productmangement-80cab.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCAd-xD97g_gxQLKqqQB2-xshC8yOidyXo',
    appId: '1:608220966228:ios:770d92ad275f0b2d19acc1', // Placeholder
    messagingSenderId: '608220966228',
    projectId: 'productmangement-80cab',
    storageBucket: 'productmangement-80cab.firebasestorage.app',
    iosBundleId: 'com.example.flutter_application_1',
  );
}