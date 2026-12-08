import '../widgets/custom_text.dart';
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
  });

  final String name;
  final String post;
  final String description;
  final String? profilePic;
  final String? postImage;
  final Widget? icon;

  ImageProvider _getImageProvider(String path) {
    return path.startsWith('http')
        ? NetworkImage(path)
        : AssetImage(path) as ImageProvider;
  }

  @override
  Widget build(BuildContext context) {
    final String? leadingImage = profilePic ?? postImage;

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          if (icon != null)
            SizedBox(
              width: ScreenUtil().setSp(50),
              height: ScreenUtil().setSp(50),
              child: Center(child: icon!),
            )
          else if (leadingImage != null)
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundImage: _getImageProvider(leadingImage),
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
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          if (profilePic != null && postImage != null) ...[
            SizedBox(width: ScreenUtil().setWidth(8)),
            ClipRRect(
              borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
              child: postImage!.startsWith('http')
                  ? Image.network(
                      postImage!,
                      width: ScreenUtil().setWidth(45),
                      height: ScreenUtil().setWidth(45),
                      fit: BoxFit.cover,
                    )
                  : Image.asset(
                      postImage!,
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
    );
  }
}