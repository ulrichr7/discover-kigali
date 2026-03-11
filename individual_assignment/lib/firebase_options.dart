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
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB36BA7uAIGaq1xzUesz7oKR0D4QFBMQjE',
    appId:
        '1:316445416581:web:YOUR_WEB_APP_ID_HERE', // TODO: Replace with your actual web app ID from Firebase Console
    messagingSenderId: '316445416581',
    projectId: 'discoverkigali',
    authDomain: 'discoverkigali.firebaseapp.com',
    storageBucket: 'discoverkigali.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB36BA7uAIGaq1xzUesz7oKR0D4QFBMQjE',
    appId: '1:316445416581:android:95566aeb1e2f86bb705dec',
    messagingSenderId: '316445416581',
    projectId: 'discoverkigali',
    storageBucket: 'discoverkigali.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyB36BA7uAIGaq1xzUesz7oKR0D4QFBMQjE',
    appId:
        '1:316445416581:android:95566aeb1e2f86bb705dec', // TODO: Replace with iOS app ID
    messagingSenderId: '316445416581',
    projectId: 'discoverkigali',
    storageBucket: 'discoverkigali.firebasestorage.app',
  );
}
