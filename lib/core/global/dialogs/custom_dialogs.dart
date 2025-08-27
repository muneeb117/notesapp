import 'dart:io';
import 'dart:ui';
import '../function/gap.dart';
import '../function/resize.dart';
import '../widgets/processing_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Future showCustomDialog(
  BuildContext context, {
  required Widget content,
  bool barrierDismissible = true,
}) {
  return showDialog(
    barrierColor: Theme.of(context).hintColor.withOpacity(0.25),
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          elevation: 2,
          insetPadding: gapSymmetric(horizontal: 12),
          shadowColor: Theme.of(context).scaffoldBackgroundColor,
          surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          clipBehavior: Clip.hardEdge,
          child: Padding(padding: gapAll(12), child: content),
        ),
      );
    },
  );
}

Future showProcessingDialog(BuildContext context) {
  return showDialog(
    barrierColor: Theme.of(context).hintColor.withOpacity(0.25),
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Dialog(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          elevation: 2,
          insetPadding: gapSymmetric(horizontal: 12),
          shadowColor: Theme.of(context).scaffoldBackgroundColor,
          surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          clipBehavior: Clip.hardEdge,
          child: PopScope(
            canPop: false,
            child: Padding(
              padding: gapAll(12),
              child: const ProcessingScreen(),
            ),
          ),
        ),
      );
    },
  );
}

Future showInappProcessingDialog(BuildContext context) {
  return showDialog(
    barrierColor: Theme.of(context).hintColor.withOpacity(0.25),
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Dialog(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          elevation: 10,
          insetPadding: gapSymmetric(horizontal: 12),
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          clipBehavior: Clip.hardEdge,
          child: PopScope(canPop: false, child: _buildLoadingOverlay(context)),
        ),
      );
    },
  );
}

void showLoadingIndicator(String text, BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: AlertDialog(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
          ),
          backgroundColor: Colors.black.withOpacity(0.75),
          content: Container(
            padding: gapAll(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                _getLoadingIndicator(context),
                _getHeading(),
                _getText(text),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _getLoadingIndicator(BuildContext context) {
  return Padding(
    padding: gapOnly(bottom: 16),
    child: SizedBox(
      width: h(32),
      height: h(32),
      child: Platform.isAndroid
          ? CircularProgressIndicator(strokeWidth: w(3))
          : const CupertinoActivityIndicator(),
    ),
  );
}

Widget _getHeading() {
  return const Padding(
    padding: EdgeInsets.only(bottom: 4),
    child: Text(
      'Please wait …',
      style: TextStyle(color: Colors.white, fontSize: 16),
      textAlign: TextAlign.center,
    ),
  );
}

Widget _getText(String displayedText) {
  return Text(
    displayedText,
    style: const TextStyle(color: Colors.white, fontSize: 14),
    textAlign: TextAlign.center,
  );
}

/// Builds a simple loading overlay widget.
Widget _buildLoadingOverlay(BuildContext context) {
  return Center(
    child: Container(
      padding: gapAll(24),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_getLoadingIndicator(context), _getHeading()],
      ),
    ),
  );
}
