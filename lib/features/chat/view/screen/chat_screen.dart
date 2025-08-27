import '../../../../core/routes/imports.dart';
import '../../../home/data/model/profile_model.dart';
import '../provider/chat_provider.dart';
import '../widget/chat_message_card.dart';
import '../widget/chat_input_field.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = ProfileModel.getSelectedProfile();
    
    return ChangeNotifierProvider(
      create: (_) => ChatProvider(),
      child: Consumer<ChatProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            backgroundColor: AppColors.backgroundLight,
            body: SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: gapSymmetric(horizontal: 20, vertical: 16),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundLight,
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.textFieldBorderEnd.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                    ),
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
                          profile?.name ?? 'Profile Name',
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: t(18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      itemCount: provider.messages.length,
                      itemBuilder: (context, index) {
                        final message = provider.messages[index];
                        return ChatMessageCard(
                          text: message.text,
                          time: message.time,
                          isUser: message.isUser,
                          senderName: message.senderName,
                        );
                      },
                    ),
                  ),
                  ChatInputField(provider: provider),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}