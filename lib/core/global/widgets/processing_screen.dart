//inam code
import 'dart:async';

import 'dart:math';
import '../function/gap.dart';
import '../function/resize.dart';
import '../../theme/app_colors.dart';
import 'package:flutter/material.dart';

class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  String currentMessage = "Please Wait...";
  Timer? _timer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      setState(() {
        currentMessage = _getRandomMessage();
      });
    });
  }

  String _getRandomMessage() {
    List<String> processingMessages = [
      "Preparing...",
      "Analyzing...",
      "Assembling...",
    ];
    return processingMessages[_random.nextInt(processingMessages.length)];
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        gapVertical(30),
        ShaderMask(
          shaderCallback: (Rect bounds) {
            return AppColors.gradient.createShader(bounds);
          },
          blendMode: BlendMode.srcIn,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircularProgressIndicator(
              strokeCap: StrokeCap.round,
              strokeWidth: w(6),
            ),
          ),
        ),
        gapVertical(20),
        Text(
          currentMessage,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        gapVertical(30),
      ],
    );
  }
}
