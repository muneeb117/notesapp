import '../../../../core/routes/imports.dart';

class ActionCard extends StatelessWidget {
  final Color backgroundColor;
  final String iconPath;
  final String title;
  final VoidCallback onTap;

  const ActionCard({
    super.key,
    required this.backgroundColor,
    required this.iconPath,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: gapSymmetric(vertical: 8),
        padding: gapSymmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                Colors.black,
                BlendMode.srcIn,
              ),
            ),
            gapHorizontal(10),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: h(16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}