import '../../../core/routes/imports.dart';

class LogCard extends StatelessWidget {
  final String date;
  final String time;
  final String title;
  final String description;
  final VoidCallback? onTap;

  const LogCard({
    super.key,
    required this.date,
    required this.time,
    required this.title,
    required this.description,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) onTap!();
        Navigator.pushNamed(context, '/documentLog');
      },
      child: Container(
        margin: gapSymmetric(vertical: 6),
        padding: gapSymmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Theme.of(context).hintColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: gapSymmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: Theme.of(context).hintColor.withOpacity(0.3),
                ),
              ),
              child: Text(
                '$date - $time',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontSize: t(10),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            gapVertical(6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: t(16),
                    ),
                  ),
                ),
                Icon(
                  Icons.more_horiz,
                  size: h(20),
                ),
              ],
            ),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Theme.of(context).hintColor,
                fontWeight: FontWeight.w400,
                fontSize: t(12),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
