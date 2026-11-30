import 'dart:io';

import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseConfig{
  static FirebaseOptions get platformOptions{
    if(Platform.isIOS||Platform.isMacOS){
      return const FirebaseOptions(
          apiKey: 'AIzaSyCo5VoWIR0-oP1wEyUZ8yrg7jE0hW-kx8M',
          appId: '1:233354630781:android:9fd8c19522fb952cc44314',
          messagingSenderId: '233354630781',
          projectId:'automotive-d3dcb',
        iosBundleId: 'com.auto.automotive',
        iosClientId: '233354630781-2fqfj9lm58qug889qt6d478dmueqcoj7.apps.googleusercontent.com',
      );
    }else{
      return const FirebaseOptions(
          apiKey: 'AIzaSyCo5VoWIR0-oP1wEyUZ8yrg7jE0hW-kx8M',
          appId: '1:233354630781:android:9fd8c19522fb952cc44314',
          messagingSenderId:'233354630781',
          projectId: 'automotive-d3dcb',
        androidClientId: '233354630781-2fqfj9lm58qug889qt6d478dmueqcoj7.apps.googleusercontent.com',
      );
    }
  }
}