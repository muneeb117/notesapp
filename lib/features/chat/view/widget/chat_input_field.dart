import '../../../../core/routes/imports.dart';
import '../provider/chat_provider.dart';

class ChatInputField extends StatelessWidget {
  final ChatProvider provider;

  const ChatInputField({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: gapSymmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        border: Border(
          top: BorderSide(
            color: AppColors.textFieldBorderEnd.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: gapSymmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.textField,
                  borderRadius: BorderRadius.circular(h(10)),
                  border: Border.all(
                    color: AppColors.textFieldBorderEnd,
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: provider.messageController,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: t(14),
                  ),
                  decoration: InputDecoration(
                    hintText: 'Type your message...',
                    hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: t(14),
                      color: AppColors.hintLight,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                  ),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => provider.sendMessage(),
                ),
              ),
            ),
            gapHorizontal(12),
            GestureDetector(
              onTap: provider.sendMessage,
              child: Container(
                width: w(50),
                height: h(50),
                decoration: BoxDecoration(
                  color: AppColors.card4,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    SvgIcons.assetsIconsSend,
                    width: w(24),
                    height: h(24),
                    colorFilter: ColorFilter.mode(
                      AppColors.black,
                      BlendMode.srcIn,
                    ),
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