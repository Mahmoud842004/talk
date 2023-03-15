import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';
import 'package:provider/provider.dart';
import 'package:talk/screens/homescreen/callspage.dart';
import 'package:talk/screens/homescreen/settingspage/settingspage.dart';
import 'package:talk/screens/homescreen/messagespage/messagespage.dart';
import 'package:talk/services/adaptive and responsive/adaptivescafold.dart';
import 'package:talk/services/providers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key, required this.userid}) : super(key: key);
  final String userid;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO: adding update isonline feature
  final _controller = PersistentTabController(initialIndex: 0);


  List<Widget> _buildScreens() {
    return [
      const MessagesPage(),
      const CallPage(),
      const SettingsPage(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: Icon(
          Platform.isAndroid
              ? Icons.message
              : CupertinoIcons.bubble_middle_bottom,
        ),
        activeColorPrimary: Colors.green,
        inactiveColorPrimary: Colors.grey[400],
      ),
      PersistentBottomNavBarItem(
        icon: Icon(
          Platform.isAndroid ? Icons.phone : CupertinoIcons.phone,
        ),
        activeColorPrimary: Colors.green,
        inactiveColorPrimary: Colors.grey[400],
      ),
      PersistentBottomNavBarItem(
        icon: Icon(
          Platform.isAndroid ? Icons.settings : CupertinoIcons.settings,
        ),
        activeColorPrimary: Colors.green,
        inactiveColorPrimary: Colors.grey[400],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    HideNavigationBar hideprovider = Provider.of<HideNavigationBar>(context);
    return AdaptiveScafold(
      child: SafeArea(
        child: PersistentTabView(
          context,
          controller: _controller,
          hideNavigationBar: hideprovider.hide,
          screens: _buildScreens(),
          items: _navBarsItems(),
          confineInSafeArea: true,
          resizeToAvoidBottomInset: true,
          hideNavigationBarWhenKeyboardShows: true,
          decoration: NavBarDecoration(
            borderRadius: BorderRadius.circular(10.0),
            colorBehindNavBar: Colors.white,
          ),
          popAllScreensOnTapOfSelectedTab: true,
          popActionScreens: PopActionScreensType.all,
          itemAnimationProperties: const ItemAnimationProperties(
            duration: Duration(milliseconds: 200),
            curve: Curves.ease,
          ),
          screenTransitionAnimation: const ScreenTransitionAnimation(
            animateTabTransition: true,
            curve: Curves.ease,
            duration: Duration(milliseconds: 200),
          ),
          navBarStyle:
              Platform.isAndroid ? NavBarStyle.style3 : NavBarStyle.style6,
        ),
      ),
    );
  }
}
