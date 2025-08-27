

import '../../routes/imports.dart';

void showWarningToast(String title, String message, BuildContext context) {
  toastification.show(
    context: context,
    type: ToastificationType.warning,
    style: ToastificationStyle.flatColored,
    autoCloseDuration: const Duration(seconds: 2),
    title: Text(title),
    description: Text(message),
    alignment: Alignment.topCenter,
    animationDuration: const Duration(milliseconds: 300),
    icon: Text('⚠️', style: TextStyle(fontSize: h(36))),
    showIcon: true,
    primaryColor: Colors.orange.shade500,
    backgroundColor: Theme.of(context).cardColor,
    foregroundColor: Theme.of(context).colorScheme.scrim,
    padding: gapSymmetric(horizontal: 12, vertical: 16),
    margin: gapSymmetric(horizontal: 12, vertical: 8),
    borderRadius: BorderRadius.circular(t(10)),
    showProgressBar: false,
    dragToClose: true,
    applyBlurEffect: false,
  );
}

void showSuccessToast(String title, String message, BuildContext context) {
  toastification.show(
    context: context,
    type: ToastificationType.success,
    style: ToastificationStyle.flatColored,
    autoCloseDuration: const Duration(seconds: 3),
    title: Text(title),
    description: Text(message),
    alignment: Alignment.bottomLeft,
    animationDuration: const Duration(milliseconds: 300),
    icon: Text('🎉', style: TextStyle(fontSize: h(36))),
    showIcon: true,
    primaryColor: Colors.green,
    backgroundColor: Theme.of(context).cardColor,
    foregroundColor: Theme.of(context).colorScheme.scrim,
    padding: gapSymmetric(horizontal: 12, vertical: 16),
    margin: gapSymmetric(horizontal: 12, vertical: 8),
    borderRadius: BorderRadius.circular(t(10)),
    showProgressBar: false,
    dragToClose: true,
    applyBlurEffect: false,
  );
}

void showErrorToast(String title, String message, BuildContext context) {
  toastification.show(
    context: context,
    type: ToastificationType.error,
    style: ToastificationStyle.flatColored,
    autoCloseDuration: const Duration(seconds: 3),
    title: Text(title),
    description: Text(message),
    alignment: Alignment.topCenter,
    animationDuration: const Duration(milliseconds: 300),
    icon: Text('❌', style: TextStyle(fontSize: h(30))),
    showIcon: true,
    primaryColor: Colors.red,
    backgroundColor: Theme.of(context).cardColor,
    foregroundColor: Theme.of(context).colorScheme.scrim,
    padding: gapSymmetric(horizontal: 12, vertical: 16),
    margin: gapSymmetric(horizontal: 12, vertical: 8),
    borderRadius: BorderRadius.circular(t(10)),
    showProgressBar: false,
    dragToClose: true,
    applyBlurEffect: false,
  );
}

String get getGreeting {
  final hour = DateTime.now().hour;
  if (hour >= 5 && hour < 12) {
    return 'dashboard.greatings.morning';
  } else if (hour >= 12 && hour < 18) {
    return 'dashboard.greatings.afternoon';
  } else {
    return 'dashboard.greatings.evening';
  }
}

double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
  const double earthRadiusKm = 6371.0;
  double degToRad(double deg) => deg * pi / 180.0;
  final double dLat = degToRad(lat2 - lat1);
  final double dLon = degToRad(lon2 - lon1);
  final double a =
      pow(sin(dLat / 2), 2) +
      cos(degToRad(lat1)) * cos(degToRad(lat2)) * pow(sin(dLon / 2), 2);
  final double c = 2 * atan2(sqrt(a), sqrt(1 - a));
  return earthRadiusKm * c;
}

bool isToday(DateTime date) {
  final now = DateTime.now();
  return date.year == now.year &&
      date.month == now.month &&
      date.day == now.day;
}
