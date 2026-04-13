import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDy8_ieQhu8qVkewjw2affXsHmj0ZmVod8',
    appId: '1:182478967468:android:fb098be7d3007a882b8509',
    messagingSenderId: '182478967468',
    projectId: 'chat-app-1148d',
    storageBucket: 'chat-app-1148d.firebasestorage.app',
  );
}
