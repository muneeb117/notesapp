

import '../../../core/routes/imports.dart';
import 'dart:ui';
import 'package:dotted_border/dotted_border.dart';

class DownloadSummaryDialog extends StatefulWidget {
  const DownloadSummaryDialog({super.key});

  @override
  State<DownloadSummaryDialog> createState() => DownloadSummaryDialogState();
}

class DownloadSummaryDialogState extends State<DownloadSummaryDialog> {
  String selectedMonth = 'Select Month';
  bool isMonthDropdownOpen = false;
  
  final List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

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
                      'Summary',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: t(20),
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
                  'Overview of your weekly/monthly inputs',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: t(14),
                  ),
                ),
                gapVertical(18),
                DottedBorder(
                  color: AppColors.dottedBorderColor,
                  strokeWidth: 1,
                  dashPattern: [5, 6],
                  borderType: BorderType.RRect,
                  radius: Radius.circular(16),
                  padding: gapSymmetric(horizontal: 10, vertical: 10),
                  child: Row(
                    children: [
                       SvgPicture.asset(
                        SvgIcons.assetsIconsDownload,
                        width: 24,
                        height: 24,
                      ),
                      gapHorizontal(6),
                      Text(
                        'Download Weekly Summary',
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: t(14),
                        ),
                      ),
                    ],
                  ),
                ),
                gapVertical(12),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: AppColors.hintLight.withOpacity(0.3),
                        thickness: 1,
                      ),
                    ),
                    gapHorizontal(12),
                    Text(
                      'or',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: t(14),
                        color: AppColors.hintLight,
                      ),
                    ),
                    gapHorizontal(12),
                    Expanded(
                      child: Divider(
                        color: AppColors.hintLight.withOpacity(0.3),
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                gapVertical(12),
                Text(
                  'Download Monthly Summary',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: t(14),
                  ),
                ),
                gapVertical(10),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isMonthDropdownOpen = !isMonthDropdownOpen;
                    });
                  },
                  child: Container(
                    padding: gapSymmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.textFieldBorderEnd,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedMonth,
                          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: t(14),
                            color: selectedMonth == 'Select Month' 
                              ? AppColors.hintLight 
                              : AppColors.black,
                          ),
                        ),
                        Icon(
                          isMonthDropdownOpen 
                            ? Icons.keyboard_arrow_up 
                            : Icons.keyboard_arrow_down,
                          size: t(24),
                          color: AppColors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                if (isMonthDropdownOpen)
                  Container(
                    margin: gapOnly(top: 8),
                    constraints: BoxConstraints(maxHeight: h(200)),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.textFieldBorderEnd,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: BouncingScrollPhysics(),
                      itemCount: months.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedMonth = months[index];
                              isMonthDropdownOpen = false;
                            });
                          },
                          child: Container(
                            padding: gapSymmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              border: index != months.length - 1
                                ? Border(
                                    bottom: BorderSide(
                                      color: AppColors.textFieldBorderEnd.withOpacity(0.3),
                                      width: 1,
                                    ),
                                  )
                                : null,
                            ),
                            child: Text(
                              months[index],
                              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: t(14),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                gapVertical(32),
                CustomButton(
                  width: double.infinity,
                  height: h(50),
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  borderRadius: h(12),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Download',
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