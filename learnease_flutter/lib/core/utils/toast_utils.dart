import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class ToastUtils {
  static void showSuccess(
    BuildContext context, {
    required String message,
    String? title,
    Duration? duration,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flatColored,
      title: Text(title ?? 'Success'),
      description: Text(message),
      autoCloseDuration: duration ?? const Duration(seconds: 4),
      alignment: Alignment.topRight,
    );
  }

  static void showError(
    BuildContext context, {
    required String message,
    String? title,
    Duration? duration,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.flatColored,
      title: Text(title ?? 'Error'),
      description: Text(message),
      autoCloseDuration: duration ?? const Duration(seconds: 4),
      alignment: Alignment.topRight,
    );
  }

  static void showWarning(
    BuildContext context, {
    required String message,
    String? title,
    Duration? duration,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.warning,
      style: ToastificationStyle.flatColored,
      title: Text(title ?? 'Warning'),
      description: Text(message),
      autoCloseDuration: duration ?? const Duration(seconds: 4),
      alignment: Alignment.topRight,
    );
  }

  static void showInfo(
    BuildContext context, {
    required String message,
    String? title,
    Duration? duration,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.info,
      style: ToastificationStyle.flatColored,
      title: Text(title ?? 'Info'),
      description: Text(message),
      autoCloseDuration: duration ?? const Duration(seconds: 4),
      alignment: Alignment.topRight,
    );
  }
}
