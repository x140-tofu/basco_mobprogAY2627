### Basco, Michelle Ann L.
### 2024-1007998
### INF241

Laboratory 0: Discussion
- 

The primary challenges I have encountered while setting up my Flutter development environment and running my initial project are the following:
- Updating the Flutter in command prompt: The flutter involves inputting commands and upon typing the "flutter doctor -v", it says that there is a new version. I, then, entered the command provided and it said there was an error with one of the licenses. By following the instructions, I was able to update the flutter inside the command prompt.
- Creating a new virtual device in Android Studio: I was busy updating the Flutter in my device that I was not able to catch up on how to create a new device for my project. After navigating myself inside the Android Studio, I have learned that by closing the open project and going to Virtual Manager allows me to create a new virtual device for my project.
- Confused by the Git Instruction: This was the last part of the laboratory activity and what made me confused was seeing the Git Instruction in the provided material and the Git Instruction in the GitHub repository that I created. Upon checking both instructions, I decided to follow the instructions in the provided material as this is the requirement under this activity.

Reflection
- As I have finished the laboratory and looking up through the experience I had, I have learned that majority of my problems revolved around misunderstanding the instructions. Therefore, I have reflected on the best practices that I should adopt in future tasks is to take note on my successful prompts and also take note on the errors I have encountered.

Laboratory 1: Discussion
-

During this laboratory, I have learned to create an interface with images like FaceBook. Dart is a new language for me and I have learned a lot by its simplicity. However, there are circumstances I encountered along the way, which are the following:
- Android Studio: I could not download my Android studio, in which I could not use the emulator or the chrome as well since there was an error with utilizing the website. So, I decided to use my phone for it. With this, I discovered the real problem of my device, which is the Gradle for Java running in the background. I have disabled the extension then there were still errors. After asking AI for solutions, it said I should download the upgraded version instead. It took a lot of tries. Finally, it worked.
- SDK: There are a lot of upgrades, it took too long that I cannot do it properly due to using mobile data only. 
- Transferring from another PC to Personal Laptop: There are a lot to download and to update as well to progress.

Reflection:
- I am sorry for submitting beyond the deadline despite the opportunity of it as the deadline was moved. However, there were a lot of errors with transferring devices that I did not account to. I did not do it ahead of time because I anticipated there could be problems when transferring and decided to use the computers in our laboratory but not this worse :<. I will be responsible for my late submission. Also, I have learned to use my laptop instead onwards to lessen further problems.

Laboratory 2: Discussion
-

For this laboratory activity, I really enjoyed modifying the UI of the app. I did not encounter a lot of problems, but I did encounter some errors that I, finally, understood.
- The Profile button error: I encountered an error with the Profile button because every time I click it, a few clicks later, it will show a red screen error. I have now understood that putting a value on the _onTappedBar, which is the (value==2), makes it understand that it will be accepting only 2 pages: NewsFeedScreen() and NotificationScreen(), under the PageView.
- Limited Pixels on Notification Screen: It said that I had a limit on what notification page will show. It is showing an error regarding the child: const Column(. To fix it, I used a ListView instead and made the children const that allowed it to have no overflow errors since Column forces it to fit in while ListView makes it scrollable.

Reflection:
- I have learned a lot with displays which I will continue to remember.

Laboratory 3: Discussion
-
For this laboratory activity, I created the profile screen and enjoyed it as if it really is my own FB app. I integrated the widgets into another screen by:

- Reusing: Just like in the enhancement part, I imported the custom widgets like PostCard, CustomInformation, CustomButton, and CustomText into ProfileScreen, NewsFeedScreen, and NotificationScreen so I don't have to rewrite the same code.

I have also encountered small challenges along the way:

- Overflow and Couldn't scroll back: Having multiple posts inside a fixed height showed a yellow and black errors and stuck scrolling. I fixed this by using NestedScrollView with ListView inside the tabs so the whole profile scrolls smoothly.

- The Empty Values: The empty strings caused me a small image error in the newsfeed screen. I updated the widgets to check whether a path is a web link, a local asset, or empty, showing a default person icon when blank.

Laboratory 4: Discussion
-
For this laboratory activity, I enjoyed making the app feel more interactive like I can click on posts and notifications to view their full details and interact with the like button. During this activity, I learned the differences between navigation methods and constructors in Flutter:

- The namedRoutes and Navigation using MaterialApp: `namedRoutes` lists all screens inside `MaterialApp` using route names (like `'/detail'`) and opens them with `Navigator.pushNamed()`, passing data through `arguments`. On the other hand, `Navigator.push()` with `MaterialPageRoute` opens the next screen directly when tapped (like in `PostCard` and `CustomInformation`) and lets us pass data straight through its parameters.
- The Default Constructor and Named Constructor: A default constructor uses the exact class name (like `DetailScreen({...})`) to create the widget and pass values using `{named}` or positional parameters. On the other hand, a named constructor (like `ClassName.custom(...)`) gives a class other specific ways to be created with preset values.

I have also encountered small challenges along the way:

- File and Parameter not matching on DetailScreen: At first, `detail_screen.dart` still had old starter code that did not match the parameters being passed from `PostCard` and `CustomInformation`, which caused errors. Updating `DetailScreen` with the correct parameter names and running `flutter clean` fixed the issue.
- Directing Notifications to my own posts: Tapping my notifications just showed the people's name instead of my post details. I fixed this by passing my post caption, image, date, and like count into `DetailScreen` while keeping the people's avatar (or default person icon when empty) in the notification list.

Reflection:
- I now have a clearer understanding of how screen navigation, state updates with `setState()`, and passing data through constructors work together in Flutter.