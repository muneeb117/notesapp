import 'package:ripple_wave/ripple_wave.dart';
import '../../../../core/routes/imports.dart';
import '../provider/record_provider.dart';
import '../widget/recording_button.dart';

class RecordAudio extends StatelessWidget {
  const RecordAudio({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RecordProvider(),
      child: Consumer<RecordProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            backgroundColor: AppColors.backgroundLight,
            body: SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: gapSymmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: SvgPicture.asset(
                            SvgIcons.assetsIconsBack,
                            width: w(24),
                            height: h(24),
                          ),
                        ),
                        gapHorizontal(16),
                        Text(
                          'Recording',
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: t(18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Container(
                        height: h(250),
                        width: w(300),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(t(6)),
                          border: Border.all(
                            color: AppColors.hintLight.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: Center(
                                child: provider.isRecording
                                    ? RippleWave(
                                        color: AppColors.primary.withOpacity(0.3),
                                        repeat: true,
                                        child: Container(
                                          width: w(80),
                                          height: h(80),
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: SvgPicture.asset(
                                              SvgIcons.assetsIconsRecordingmic,
                                              width: w(40),
                                              height: h(40),
                                              colorFilter: ColorFilter.mode(
                                                Colors.white,
                                                BlendMode.srcIn,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    : Container(
                                        width: w(80),
                                        height: h(80),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: SvgPicture.asset(
                                            SvgIcons.assetsIconsMic,
                                            width: w(40),
                                            height: h(40),
                                            colorFilter: ColorFilter.mode(
                                              Colors.white,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                            Container(
                              margin: gapSymmetric(horizontal: 20, vertical: 20),
                              padding: gapSymmetric(horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(t(50)),
                                border: Border.all(
                                  color: AppColors.hintLight.withOpacity(0.2),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              width: w(8),
                                              height: h(8),
                                              decoration: BoxDecoration(
                                                color: AppColors.red,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            gapHorizontal(8),
                                            Text(
                                              provider.recordingTime,
                                              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                                fontWeight: FontWeight.w400,
                                                fontSize: t(12),
                                                color: AppColors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          'Audio Recording',
                                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: t(14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  RecordingButton(provider: provider),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: gapSymmetric(horizontal: 20, vertical: 30),
                    child: CustomButton(
                      width: double.infinity,
                      height: h(50),
                      backgroundColor: AppColors.submitbutton,
                      borderRadius: t(12),
                      onPressed: () {
                        provider.submitRecording();
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Submit',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}