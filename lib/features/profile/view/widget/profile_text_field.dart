import '../../../../core/routes/imports.dart';

class ProfileTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;

  const ProfileTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: t(14),
            color: AppColors.black,
          ),
        ),
        gapVertical(6),
        Container(
          padding: gapSymmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(t(12)),
            border: Border.all(
              color: AppColors.hintLight.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: TextField(
            controller: controller,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: t(14),
              color: AppColors.hintLight,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              isDense: true,
              hintText: hintText,
              hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: t(14),
                color: AppColors.hintLight,
              ),
            ),
          ),
        ),
      ],
    );
  }
}