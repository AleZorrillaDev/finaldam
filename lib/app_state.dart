
import 'package:flutter/foundation.dart';
import 'models/models.dart';

class AppState {
  AppState._();

  /// Demo: cambia rol desde Perfil. En producción viene desde Firebase Auth / claims.
  static final ValueNotifier<UserRole> role = ValueNotifier(UserRole.client);

  /// Índice de navegación (por rol se recalcula)
  static final ValueNotifier<int> tabIndex = ValueNotifier(0);
}
