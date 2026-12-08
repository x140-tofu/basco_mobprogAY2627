import '../widgets/custom_info.dart' as info;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          info.CustomInformation(
            name: 'Alec',
            post: 'Your Post',
            description: 'Liked your post.',
            profilePic: '',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Varka',
            post: 'Your Post',
            description: 'Liked your post.',
            profilePic: 'https://i.pinimg.com/736x/46/cd/7d/46cd7dedc18122aa300c395973379f60.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Xiao',
            post: 'Your Post',
            description: 'Liked your post.',
            profilePic: 'assets/images/xiao.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Arataki Itto',
            post: 'Your Post',
            description: 'Commented on your photo.',
            profilePic: 'assets/images/itto.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Xiao',
            post: 'Your Post',
            description: 'Favorited your post.',
            profilePic: 'assets/images/xiao.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'BuZeng cHIlde',
            post: 'Your Post',
            description: 'Haha your post.',
            profilePic: 'assets/images/childe.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'BuZeng cHIlde',
            post: 'Your Post',
            description: 'Commented your post.',
            profilePic: 'assets/images/childe.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Detective Heizou',
            post: 'Your Post',
            description: 'Shared your post.',
            profilePic: 'assets/images/heizou.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Kazuha',
            post: 'Added you',
            description: 'Active 58m ago',
            profilePic: 'assets/images/kazuha.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Bente',
            post: 'Mentioned you',
            description: 'Tagged you on a comment "ANO NA TEH"',
            profilePic: 'assets/images/venti.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Zhongli',
            post: 'Created a post',
            description: 'Posted "Missing my son, Xiao :("',
            profilePic: 'assets/images/zhongli.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Tsaritsa',
            post: 'Created a post',
            description: 'Posted "LF Pyro Gnosis. DM if found."',
            profilePic: 'assets/images/tsaritsa.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Nahida',
            post: 'Mentioned you',
            description: 'Tagged you on a post "I MISS U SISS"',
            profilePic: 'assets/images/nahida.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Bente',
            post: 'Your Comment',
            description: 'Liked your comment',
            profilePic: 'assets/images/venti.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Bente',
            post: 'Mentioned you',
            description: 'Tagged you on a comment "TARA NA ANO NA"',
            profilePic: 'assets/images/venti.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Hat Guy',
            post: 'Messaged you',
            description: 'Check your message requests.',
            profilePic: 'assets/images/wanderer.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Hat Guy',
            post: 'Messaged you',
            description: 'Check your message requests.',
            profilePic: 'assets/images/wanderer.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Hat Guy',
            post: 'Messaged you',
            description: 'Check your message requests.',
            profilePic: 'assets/images/wanderer.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Arataki Itto',
            post: 'Your Post',
            description: 'Liked your post',
            profilePic: 'assets/images/itto.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Arataki Itto',
            post: 'Messaged you',
            description: 'Check your message inbox.',
            profilePic: 'assets/images/itto.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Xiao',
            post: 'Messaged you',
            description: 'Check your message inbox.',
            profilePic: 'assets/images/xiao.jpg',
          ),
          Divider(),
          info.CustomInformation(
            name: 'Xiao',
            post: 'Messaged you',
            description: 'Check your message inbox.',
            profilePic: 'assets/images/xiao.jpg',
          ),
          Divider(),
        ],
      ),
    );
  }
}