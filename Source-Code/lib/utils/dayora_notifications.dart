import 'package:material_ui/material_ui.dart';

abstract final class DayoraNotifications {
  static void showSuccess(BuildContext context, String message) {
    _show(context, message: message, icon: Icons.check_circle_outline);
  }

  static void showError(BuildContext context, String message) {
    final colors = Theme.of(context).colorScheme;
    _show(
      context,
      message: message,
      icon: Icons.error_outline,
      backgroundColor: colors.error,
      foregroundColor: colors.onError,
    );
  }

  static void showInfo(BuildContext context, String message) {
    _show(context, message: message, icon: Icons.info_outline);
  }

  static void _show(
    BuildContext context, {
    required String message,
    required IconData icon,
    Color? backgroundColor,
    Color? foregroundColor,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor,
        content: Row(
          children: [
            Icon(icon, color: foregroundColor ?? Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: foregroundColor ?? Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
