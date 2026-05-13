import 'package:flutter/services.dart';
import 'message_type.dart';

/// The kind of haptic feedback to fire alongside a toast or snackbar.
///
/// These map directly to Flutter's built-in [HapticFeedback] methods, so no
/// extra dependency or Android permission is required. On platforms without
/// haptic hardware (web, desktop, emulators) the call is a silent no-op.
enum HapticFeedbackType {
  /// Light tap. Good for subtle confirmation (e.g. info messages).
  lightImpact,

  /// Medium tap. A reasonable default for general feedback.
  mediumImpact,

  /// Strong tap. Good for errors or attention-grabbing alerts.
  heavyImpact,

  /// Short selection click. Good for success/selection moments.
  selectionClick,

  /// Generic vibrate (longer than the impact variants on Android).
  vibrate,
}

/// Returns the default [HapticFeedbackType] for a given [MessageType].
///
/// - [MessageType.error] -> [HapticFeedbackType.heavyImpact]
/// - [MessageType.warning] -> [HapticFeedbackType.mediumImpact]
/// - [MessageType.success] -> [HapticFeedbackType.selectionClick]
/// - [MessageType.info] / null -> [HapticFeedbackType.lightImpact]
HapticFeedbackType defaultHapticForMessageType(MessageType? type) {
  switch (type) {
    case MessageType.error:
      return HapticFeedbackType.heavyImpact;
    case MessageType.warning:
      return HapticFeedbackType.mediumImpact;
    case MessageType.success:
      return HapticFeedbackType.selectionClick;
    case MessageType.info:
    case null:
      return HapticFeedbackType.lightImpact;
  }
}

/// Triggers the requested haptic feedback. Safe to call on any platform —
/// platforms without haptic support silently ignore the call.
void triggerHapticFeedback(HapticFeedbackType type) {
  switch (type) {
    case HapticFeedbackType.lightImpact:
      HapticFeedback.lightImpact();
    case HapticFeedbackType.mediumImpact:
      HapticFeedback.mediumImpact();
    case HapticFeedbackType.heavyImpact:
      HapticFeedback.heavyImpact();
    case HapticFeedbackType.selectionClick:
      HapticFeedback.selectionClick();
    case HapticFeedbackType.vibrate:
      HapticFeedback.vibrate();
  }
}
