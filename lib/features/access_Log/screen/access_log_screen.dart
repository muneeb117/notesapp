import 'package:profile_assistant/core/images/images.dart' show Assets;

import '../../../core/routes/imports.dart';
import '../../home/data/model/profile_model.dart';
import '../provider/access_log_provider.dart';
import '../widget/log_card.dart';
import '../widget/calendar_widget.dart';
import '../widget/download_summary_dialog.dart';

class AccessLogScreen extends StatelessWidget {
  const AccessLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = ProfileModel.getSelectedProfile();
    
    return ChangeNotifierProvider(
      create: (_) => AccessLogProvider(),
      child: Consumer<AccessLogProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Padding(
                padding: gapSymmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gapVertical(20),
                    Row(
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
                          'Log Book',
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: t(20),
                          ),
                        ),
                      ],
                    ),
                    gapVertical(10),
                    Row(
                      children: [
                        Container(
                          width: w(70),
                          height: h(70),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage(profile?.image ?? Assets.assetsImagesUser),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        gapHorizontal(16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile?.name ?? 'Sarah',
                              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: t(18),
                              ),
                            ),
                            gapVertical(4),
                            Text(
                              '${profile?.role ?? 'RelationshipRole'} • ${profile?.date ?? '12 April 2001'}',
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: t(14),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    gapVertical(10),
                    CalendarWidget(provider: provider),
                    gapVertical(6),
                    Expanded(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: provider.logEntries.length,
                        itemBuilder: (context, index) {
                          final entry = provider.logEntries[index];
                          return LogCard(
                            date: entry['date'],
                            time: entry['time'],
                            title: entry['title'],
                            description: entry['description'],
                            onTap: () {},
                          );
                        },
                      ),
                    ),
                    gapVertical(20),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            height: h(50),
                            backgroundColor: Colors.white,
                            border: BorderSide(
                              color: AppColors.black,
                              width: 2,
                            ),
                            borderRadius: t(12),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => DownloadSummaryDialog(),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  SvgIcons.assetsIconsSummary,
                                  width: 24,
                                  height: 24,
                                ),
                                gapHorizontal(8),
                                Text(
                                  'Summary',
                                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        gapHorizontal(12),
                        Expanded(
                          child: CustomButton(
                            height: h(50),
                            backgroundColor: Color(0xFFFFB3BA),
                            borderRadius: t(12),
                            onPressed: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add,
                                  size: t(24),
                                  color: Colors.black,
                                ),
                                gapHorizontal(4),
                                Text(
                                  'New Recording',
                                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: t(16),
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    gapVertical(30),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

}