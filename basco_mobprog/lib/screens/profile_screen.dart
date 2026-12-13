import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 200,
                          decoration: BoxDecoration(
                            color: FB_LIGHT_PRIMARY,
                            image: const DecorationImage(
                              image: NetworkImage(
                                'https://i.pinimg.com/736x/e8/f3/3b/e8f33bfb5883276c399fff5ee99da354.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -50,
                          left: ScreenUtil().setWidth(20),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const CircleAvatar(
                                radius: 50,
                                backgroundImage: AssetImage(
                                  'assets/images/userProfile.jpg',
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.grey[300],
                                  child: const Icon(
                                    Icons.camera_alt,
                                    size: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(55)),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setWidth(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'Michelle Basco',
                            fontWeight: FontWeight.bold,
                            fontSize: ScreenUtil().setSp(20),
                            color: Colors.black,
                          ),
                          SizedBox(height: ScreenUtil().setHeight(5)),
                          Row(
                            children: [
                              CustomText(
                                text: '14.3K',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(5)),
                              CustomText(
                                text: 'followers',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(8)),
                              Icon(
                                Icons.circle,
                                size: ScreenUtil().setSp(5),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(8)),
                              CustomText(
                                text: '670',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(5)),
                              CustomText(
                                text: 'following',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          SizedBox(height: ScreenUtil().setHeight(10)),
                          Row(
                            children: [
                              CustomButton(
                                buttonName: 'Follow',
                                onPressed: () {},
                              ),
                              SizedBox(width: ScreenUtil().setWidth(10)),
                              CustomButton(
                                buttonName: 'Message',
                                onPressed: () {},
                                buttonType: 'outlined',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    TabBar(
                      indicatorColor: FB_DARK_PRIMARY,
                      tabs: [
                        Tab(
                          child: CustomText(
                            text: 'Posts',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                          ),
                        ),
                        Tab(
                          child: CustomText(
                            text: 'About',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                          ),
                        ),
                        Tab(
                          child: CustomText(
                            text: 'Photos',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              _posts(),
              _about(),
              _photos(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        PostCard(
          userName: 'Michelle Basco',
          postContent: 'Super pretty talaga sa Snezhnaya, pero mas maganda pa rin ako.',
          numOfLikes: 1211,
          date: 'December 8',
          profilePic: 'assets/images/userProfile.jpg',
          currentUserProfilePic: 'assets/images/userProfile.jpg',
        ),
        PostCard(
          userName: 'Michelle Basco',
          postContent: 'Miss ko na asawa k guys...',
          numOfLikes: 2512,
          date: 'December 5',
          profilePic: 'assets/images/userProfile.jpg',
          postImage: 'assets/images/post1.jpg',
          currentUserProfilePic: 'assets/images/userProfile.jpg',
        ),
        PostCard(
          userName: 'Michelle Basco',
          postContent: 'merry xmas guysess',
          numOfLikes: 3107,
          date: 'December 3',
          profilePic: 'assets/images/userProfile.jpg',
          postImage: 'assets/images/post2.jpg',
          currentUserProfilePic: 'assets/images/userProfile.jpg',
        ),
        PostCard(
          userName: 'Michelle Basco',
          postContent: 'WARAHEL ang haba pla ng mga archon quest ngayon...',
          numOfLikes: 890,
          date: 'November 30',
          profilePic: 'assets/images/userProfile.jpg',
          currentUserProfilePic: 'assets/images/userProfile.jpg',
        ),
        PostCard(
          userName: 'Michelle Basco',
          postContent: 'pst poge d2 ang tingin..',
          numOfLikes: 1876,
          date: 'November 28',
          profilePic: 'assets/images/userProfile.jpg',
          postImage: 'assets/images/post3.jpg',
          currentUserProfilePic: 'assets/images/userProfile.jpg',
        ),
        PostCard(
          userName: 'Michelle Basco',
          postContent: 'HAHAHAHSHSHS KHIT CNU TLGA MARINIG YON AALIS EH',
          numOfLikes: 1029,
          date: 'November 20',
          profilePic: 'assets/images/userProfile.jpg',
          postImage: 'assets/images/post4.jpg',
          currentUserProfilePic: 'assets/images/userProfile.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        CustomInformation(
          name: 'Works at',
          post: 'Sa Puso Mo',
          description: 'Sa Puso Mo Lang Forever',
          atProfile: true,
          icon: Icon(Icons.work, size: ScreenUtil().setSp(30), color: FB_PRIMARY),
        ),
        CustomInformation(
          name: 'Currently lives in',
          post: 'Pasay City',
          description: 'Philippines',
          atProfile: true,
          icon: Icon(Icons.location_on, size: ScreenUtil().setSp(30), color: FB_PRIMARY),
        ),
        CustomInformation(
          name: 'Favorite Game',
          post: 'Genshin Impact',
          description: 'Playing since 2020',
          atProfile: true,
          icon: Icon(Icons.videogame_asset, size: ScreenUtil().setSp(30), color: FB_PRIMARY),
        ),
        CustomInformation(
          name: 'In a Relationship with',
          post: 'Alec',
          description: 'Since June 2026',
          atProfile: true,
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(30), color: FB_PRIMARY),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/post1.jpg',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/post2.jpg',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/post3.jpg',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/post4.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}