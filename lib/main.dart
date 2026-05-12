import 'package:blogclub/article.dart';
import 'package:blogclub/home.dart';
import 'package:blogclub/profile.dart';
import 'package:blogclub/splash.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final primaryTextColor = Color(0xff0D253C);
    final secondaryTextColor = Color(0xff2D4379);
    final primaryColor = Color(0xff376AED);

    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        snackBarTheme: SnackBarThemeData(backgroundColor: primaryColor),

        appBarTheme: AppBarThemeData(
          titleSpacing: 32,
          backgroundColor: Theme.of(context).colorScheme.surface,
          elevation: 5,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(primaryColor),
            foregroundColor: WidgetStatePropertyAll(
              Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(
              TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),
          ),
        ),
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 15, fontFamily: 'Avenir'),
          bodySmall: TextStyle(color: secondaryTextColor),
          bodyLarge: TextStyle(
            color: primaryTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.light(
          primary: primaryColor,
          onPrimary: Colors.white,
          surface: Color(0xFFFBFCFF),
          onSurface: primaryTextColor,
        ),
      ),
      home: SplashScreen(),
      /*Stack(
        children: [
          const HomeScreen(),
          Positioned(bottom: 0, right: 0, left: 0, child: _BottomNavigation()),
        ],
      )*/
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int homeIndex = 0;
  int articleIndex = 1;
  int searchIndex = 2;
  int menuIndex = 3;

  late int selectedTabIndex = homeIndex;

  final GlobalKey<NavigatorState> _homeKey = GlobalKey();
  final GlobalKey<NavigatorState> _articleKey = GlobalKey();
  final GlobalKey<NavigatorState> _searchKey = GlobalKey();
  final GlobalKey<NavigatorState> _menuKey = GlobalKey();

  late final navigatorStateKeys = {
    homeIndex: _homeKey,
    articleIndex: _articleKey,
    searchIndex: _searchKey,
    menuIndex: _menuKey,
  };

  Future<bool> _onWillPop() async {
    if (navigatorStateKeys[selectedTabIndex]!.currentState!.canPop()) {
      navigatorStateKeys[selectedTabIndex]!.currentState!.pop();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        _onWillPop();
      },
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              bottom: 65,
              child: IndexedStack(
                index: selectedTabIndex,
                children: [
                  Navigator(
                    key: _homeKey,
                    onGenerateRoute: (settings) =>
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                  ),
                  Navigator(
                    key: _articleKey,
                    onGenerateRoute: (settings) => MaterialPageRoute(
                      builder: (context) => ArticleScreen(),
                    ),
                  ),
                  Navigator(
                    key: _searchKey,
                    onGenerateRoute: (settings) =>
                        MaterialPageRoute(builder: (context) => SearchScreen()),
                  ),
                  Navigator(
                    key: _menuKey,
                    onGenerateRoute: (settings) => MaterialPageRoute(
                      builder: (context) => ProfileScreen(),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: _BottomNavigation(
                selectedTab: (index) {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Search Screen",
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}

class _BottomNavigation extends StatefulWidget {
  final Function(int index) selectedTab;

  const _BottomNavigation({required this.selectedTab});

  @override
  State<_BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<_BottomNavigation> {
  String isActiveTab = "home";

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Container(
                  height: 65,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        color: Color(0xff9B8487).withValues(alpha: 0.3),
                      ),
                    ],
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      BottomNavigationItem(
                        iconFileName: "Home.png",
                        activeIconFileName: "Home.png",
                        title: "Home",
                        onTab: () {
                          widget.selectedTab(0);
                          setState(() {
                            isActiveTab = "home";
                          });
                        },
                        isActive: isActiveTab == "home" ? true : false,
                      ),

                      BottomNavigationItem(
                        iconFileName: "Articles.png",
                        activeIconFileName: "Articles.png",
                        title: "Articles",
                        onTab: () {
                          widget.selectedTab(1);
                          setState(() {
                            isActiveTab = "articles";
                          });
                        },
                        isActive: isActiveTab == "articles" ? true : false,
                      ),
                      SizedBox(width: 5),
                      BottomNavigationItem(
                        iconFileName: "Search.png",
                        activeIconFileName: "Search.png",
                        title: "Search",
                        onTab: () {
                          widget.selectedTab(2);
                          setState(() {
                            isActiveTab = "search";
                          });
                        },
                        isActive: isActiveTab == "search" ? true : false,
                      ),

                      BottomNavigationItem(
                        iconFileName: "Menu.png",
                        activeIconFileName: "Menu.png",
                        title: "Menu",
                        onTab: () {
                          widget.selectedTab(3);
                          setState(() {
                            isActiveTab = "menu";
                          });
                        },
                        isActive: isActiveTab == "menu" ? true : false,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Center(
            child: Container(
              height: 85,
              width: 65,
              alignment: Alignment.topCenter,
              child: Container(
                height: 65,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32.5),
                  border: Border.all(color: Colors.white, width: 8),
                  color: Color(0xff376AED),
                ),
                child: Image.asset("assets/img/icons/plus.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavigationItem extends StatelessWidget {
  final String iconFileName;
  final String activeIconFileName;
  final String title;
  final Function() onTab;
  final bool isActive;

  const BottomNavigationItem({
    super.key,
    required this.iconFileName,
    required this.activeIconFileName,
    required this.title,
    required this.onTab,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/img/icons/$iconFileName"),
          SizedBox(height: 4),
          Text(
            title,
            style: TextTheme.of(context).bodySmall!.copyWith(
              color: isActive
                  ? Theme.of(context).colorScheme.primary
                  : const Color.fromARGB(255, 80, 80, 80),
            ),
          ),
        ],
      ),
    );
  }
}
