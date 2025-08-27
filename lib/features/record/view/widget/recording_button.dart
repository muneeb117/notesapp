import '../../../../core/routes/imports.dart';
import '../provider/record_provider.dart';

class RecordingButton extends StatelessWidget {
  final RecordProvider provider;

  const RecordingButton({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: provider.toggleRecording,
      child: Container(
        width: w(40),
        height: h(40),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.black,
            width: 2,
          ),
        ),
        child: Center(
          child: Container(
            width: w(20),
            height: h(20),
            decoration: BoxDecoration(
              color: AppColors.recordred,
              shape: provider.isRecording ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: provider.isRecording ? BorderRadius.circular(t(4)) : null,
            ),
          ),
        ),
      ),
    );
  }
}