import '../../../../core/routes/imports.dart';

class ChatMessageCard extends StatelessWidget {
  final String text;
  final String time;
  final bool isUser;
  final String? senderName;

  const ChatMessageCard({
    super.key,
    required this.text,
    required this.time,
    required this.isUser,
    this.senderName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: gapSymmetric(vertical: 8, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser && senderName != null) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: w(40),
                  height: h(40),
                  decoration: BoxDecoration(
                    color: AppColors.card4,
                    shape: BoxShape.circle,
                  ),
                ),
                gapHorizontal(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        senderName!,
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: t(16),
                        ),
                      ),
                      gapVertical(4),
                      Text(
                        text,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: t(14),
                        ),
                      ),
                      gapVertical(4),
                      Text(
                        time,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: t(10),
                          color: AppColors.hintLight,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ] else if (isUser) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: gapSymmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.card4,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(t(16)),
                            topRight: Radius.circular(t(4)),
                            bottomLeft: Radius.circular(t(16)),
                            bottomRight: Radius.circular(t(16)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              text,
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: t(14),
                                color: AppColors.black,
                              ),
                            ),
                            gapVertical(4),
                            Text(
                              time,
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: t(10),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}