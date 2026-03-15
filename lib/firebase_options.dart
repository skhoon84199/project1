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
    apiKey: 'AIzaSyB6HTx0kF18MuP1EHSJU2ieNNJvMCb1J6g',
    appId: '1:305319660343:web:ef43b4feb00abcb22828b2',
    messagingSenderId: '305319660343',
    projectId: 'swapp-d7341',
    authDomain: 'swapp-d7341.firebaseapp.com',
    storageBucket: 'swapp-d7341.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC04D5vBybLExpmh0l3MhSrRxQ-NZQhvrE',
    appId: '1:305319660343:android:502f3320192648ea2828b2',
    messagingSenderId: '305319660343',
    projectId: 'swapp-d7341',
    storageBucket: 'swapp-d7341.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAtEYmaJkMJuvS1R9-I_0_sAWOA57uAROk',
    appId: '1:305319660343:ios:94caa36e2fb134002828b2',
    messagingSenderId: '305319660343',
    projectId: 'swapp-d7341',
    storageBucket: 'swapp-d7341.firebasestorage.app',
    iosBundleId: 'com.example.swapp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAtEYmaJkMJuvS1R9-I_0_sAWOA57uAROk',
    appId: '1:305319660343:ios:94caa36e2fb134002828b2',
    messagingSenderId: '305319660343',
    projectId: 'swapp-d7341',
    storageBucket: 'swapp-d7341.firebasestorage.app',
    iosBundleId: 'com.example.swapp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyB6HTx0kF18MuP1EHSJU2ieNNJvMCb1J6g',
    appId: '1:305319660343:web:592acbc4341363672828b2',
    messagingSenderId: '305319660343',
    projectId: 'swapp-d7341',
    authDomain: 'swapp-d7341.firebaseapp.com',
    storageBucket: 'swapp-d7341.firebasestorage.app',
  );
}
