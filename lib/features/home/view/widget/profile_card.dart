import '../../../../core/routes/imports.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String role;
  final String date;
  final String image;
  final bool isSelected;
  final VoidCallback onTap;

  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
    required this.date,
    required this.image,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
        Navigator.pushNamed(context, '/profileDetails');
      },
      child: Container(
        margin: gapSymmetric(vertical: 6),
        padding: gapSymmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected 
                ? Colors.black
                : AppColors.cardBorderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: w(50),
              height: h(50),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            gapHorizontal(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: h(18),
                    ),
                  ),
                  gapVertical(2),
                  Text(
                    '$role • $date',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: h(13),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: w(44),
              height: h(44),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.cardBorderColor,
              ),
              child: Center(
                child: SvgPicture.asset(
                  SvgIcons.assetsIconsMic,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Color(0xFF2E7D6B),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}