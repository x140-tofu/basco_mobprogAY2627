import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _currentLikes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _currentLikes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _currentLikes--;
        _isLiked = false;
      } else {
        _currentLikes++;
        _isLiked = true;
      }
    });
  }

  Widget _buildAvatar(String path, {required double radius}) {
    if (path.trim().isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[300],
        child: Icon(Icons.person, color: Colors.white, size: radius * 1.2),
      );
    }
    return CircleAvatar(
      radius: radius,
      backgroundImage: path.startsWith('http')
          ? NetworkImage(path)
          : AssetImage(path) as ImageProvider,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasPostImage = widget.imageUrl.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasPostImage)
              widget.imageUrl.startsWith('http')
                  ? Image.network(
                      widget.imageUrl,
                      width: double.infinity,
                      height: ScreenUtil().setHeight(300),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        'assets/images/catmeme.png',
                        width: double.infinity,
                        height: ScreenUtil().setHeight(300),
                        fit: BoxFit.cover,
                      ),
                    )
                  : Image.asset(
                      widget.imageUrl,
                      width: double.infinity,
                      height: ScreenUtil().setHeight(300),
                      fit: BoxFit.cover,
                    ),
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setSp(15)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildAvatar(widget.profileImageUrl, radius: 22),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(16),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(12),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(4)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(14),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.more_horiz),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(15)),
                  CustomText(
                    text: widget.postContent,
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(15)),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton.icon(
                        onPressed: _toggleLike,
                        icon: Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          color: _isLiked ? FB_HEART : FB_DARK_PRIMARY,
                        ),
                        label: CustomText(
                          text: _currentLikes.toString(),
                          fontSize: ScreenUtil().setSp(13),
                          color: _isLiked ? FB_HEART : FB_DARK_PRIMARY,
                          fontWeight:
                              _isLiked ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.chat_bubble_outline,
                          color: FB_DARK_PRIMARY,
                        ),
                        label: CustomText(
                          text: 'Comment',
                          fontSize: ScreenUtil().setSp(13),
                          color: FB_DARK_PRIMARY,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.redo,
                          color: FB_DARK_PRIMARY,
                        ),
                        label: CustomText(
                          text: 'Share',
                          fontSize: ScreenUtil().setSp(13),
                          color: FB_DARK_PRIMARY,
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}