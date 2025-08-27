import '../../../../core/routes/imports.dart';
import 'dart:ui';
import 'package:dotted_border/dotted_border.dart';

class UploadDialog extends StatelessWidget {
  const UploadDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.1),
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Center(
          child: Container(
            margin: gapSymmetric(horizontal: 20),
            padding: gapAll(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upload Document Or Audio',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: h(20),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.close,
                        size: t(24),
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                gapVertical(8),
                Text(
                  'Overview of your daily updates',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: h(14),
                  ),
                ),
                gapVertical(24),
                DottedBorder(
                  color: AppColors.dottedBorderColor,
                  strokeWidth: 1,
                  dashPattern: [5, 6],
                  borderType: BorderType.RRect,
                  radius: Radius.circular(20),
                  padding: gapSymmetric(horizontal: 10, vertical: 10),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/upload.svg',
                        width: 34,
                        height: 34,
                      ),
                      gapHorizontal(10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Upload Documents',
                              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: h(16),
                              ),
                            ),
                            gapVertical(4),
                            Text(
                              'Allowed Formats | docx,pdf,png',
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: h(12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                gapVertical(16),
                DottedBorder(
                  color: AppColors.dottedBorderColor,
                  strokeWidth: 1,
                  dashPattern: [5, 6],
                  borderType: BorderType.RRect,
                  radius: Radius.circular(20),
                  padding: gapSymmetric(horizontal: 10, vertical: 10),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.assetsIconsUpload,
                        width: 34,
                        height: 34,
                      ),
                      gapHorizontal(10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Upload Audio',
                              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: h(16),
                              ),
                            ),
                            gapVertical(4),
                            Text(
                              'Allowed Formats | audio.ex',
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: h(12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                gapVertical(32),
                CustomButton(
                  width: double.infinity,
                  height: h(50),
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  borderRadius: t(12),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Upload',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}