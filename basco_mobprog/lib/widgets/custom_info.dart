import '../widgets/custom_text.dart';
import '../screens/detail_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profilePic,
    this.postImage,
    this.icon,
    this.atProfile = false,
    this.date = '',
    this.numOfLikes = 0,
    this.postOwnerName = 'Michelle Basco',
    this.postOwnerProfilePic = 'assets/images/profile.jpg', // match your profile pic path
  });

  final String name;
  final String post;
  final String description;
  final String? profilePic;
  final String? postImage;
  final Widget? icon;
  final bool atProfile;
  final String date;
  final int numOfLikes;
  final String postOwnerName;
  final String postOwnerProfilePic;

  ImageProvider _getImageProvider(String path) {
    return path.startsWith('http')
        ? NetworkImage(path)
        : AssetImage(path) as ImageProvider;
  }

  @override
  Widget build(BuildContext context) {
    final String? validProfilePic =
        (profilePic != null && profilePic!.trim().isNotEmpty)
            ? profilePic
            : null;
    final String? validPostImage =
        (postImage != null && postImage!.trim().isNotEmpty) ? postImage : null;

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (!atProfile) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: postOwnerName,
                  postContent: post,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: validPostImage ?? '',
                  profileImageUrl: postOwnerProfilePic,
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            if (icon != null)
              SizedBox(
                width: ScreenUtil().setSp(50),
                height: ScreenUtil().setSp(50),
                child: Center(child: icon!),
              )
            else if (validProfilePic != null)
              CircleAvatar(
                radius: ScreenUtil().setSp(25),
                backgroundImage: _getImageProvider(validProfilePic),
              )
            else
              CircleAvatar(
                radius: ScreenUtil().setSp(25),
                backgroundColor: Colors.grey[300],
                child: const Icon(Icons.person, color: Colors.white),
              ),
            SizedBox(
              width: ScreenUtil().setWidth(10),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: atProfile ? post : 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.trim().isNotEmpty) ...[
                    SizedBox(
                      height: ScreenUtil().setHeight(5),
                    ),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade400,
                    ),
                  ],
                ],
              ),
            ),
            if (validPostImage != null) ...[
              SizedBox(width: ScreenUtil().setWidth(8)),
              ClipRRect(
                borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
                child: validPostImage.startsWith('http')
                    ? Image.network(
                        validPostImage,
                        width: ScreenUtil().setWidth(45),
                        height: ScreenUtil().setWidth(45),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, size: 30),
                      )
                    : Image.asset(
                        validPostImage,
                        width: ScreenUtil().setWidth(45),
                        height: ScreenUtil().setWidth(45),
                        fit: BoxFit.cover,
                      ),
              ),
              SizedBox(width: ScreenUtil().setWidth(8)),
            ],
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}