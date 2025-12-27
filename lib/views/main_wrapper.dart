import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mysivi/controllers/chat_controller.dart';
import 'package:mysivi/controllers/home_controller.dart';
import 'package:mysivi/core/utils/double_back_exit.dart';
import 'package:mysivi/views/home_view.dart';
import 'package:mysivi/views/placeholder_view.dart';

class MainWrapper extends StatelessWidget {
  MainWrapper({super.key});

  final HomeController controller = Get.put(HomeController());
  final ChatController chatController = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final shouldPop = await DoubleBackExit.didPopRoute();
        if (shouldPop) {
           SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: Obx(() {
          switch (controller.bottomNavIndex.value) {
            case 0:
              return const HomeView();
            case 1:
              return const PlaceholderView(title: "Status");
            case 2:
              return const PlaceholderView(title: "Settings");
            default:
              return const HomeView();
          }
        }),
        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            elevation: 2,
            currentIndex: controller.bottomNavIndex.value,
            onTap: controller.changeBottomNavIndex,
            selectedItemColor: const Color(0xFF4169FF),
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(
                icon: Icon( Icons.chat_bubble_outline,),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon( Icons.local_offer_outlined,),
                label: 'Status',
              ),
              BottomNavigationBarItem(
                icon: Icon( Icons.settings_outlined,),
                label: 'Settings',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
