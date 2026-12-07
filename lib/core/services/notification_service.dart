
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  static final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  static Future<void> initialize() async {
    // Solicitar permiso para recibir notificaciones.
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Obtener token FCM del dispositivo.
    final token = await _messaging.getToken();

    debugPrint('FCM TOKEN GENERADO: ${token ?? "ES NULL"}');
debugPrint('FCM TOKEN LONGITUD: ${token?.length ?? 0}');

    if (kDebugMode) {
      debugPrint('TOKEN FCM: $token');
    }

    // Escuchar notificaciones cuando la aplicación está abierta.
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Notificación recibida: ${message.notification?.title}');
      debugPrint('Contenido: ${message.notification?.body}');
    });

    // Detectar cuando el usuario abre una notificación.
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Notificación abierta: ${message.data}');
    });
  }
}
