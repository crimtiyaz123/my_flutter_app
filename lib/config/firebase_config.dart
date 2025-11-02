import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class FirebaseConfig {
  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: "YOUR-API-KEY",
          authDomain: "YOUR-AUTH-DOMAIN",
          projectId: "YOUR-PROJECT-ID",
          storageBucket: "YOUR-STORAGE-BUCKET",
          messagingSenderId: "YOUR-MESSAGING-SENDER-ID",
          appId: "YOUR-APP-ID"
        ),
      );
    } catch (e) {
      debugPrint('Error initializing Firebase: $e');
      rethrow;
    }
  }
}