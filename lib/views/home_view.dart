import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mysivi/controllers/home_controller.dart';
import 'package:mysivi/views/chat_history_view.dart';
import 'package:mysivi/views/users_list_view.dart';
import 'package:mysivi/widgets/custom_tab_switcher.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find();
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              floating: true,
              snap: true,
              pinned: false,
              title: Obx(
                () => CustomTabSwitcher(
                  selectedIndex: controller.currentTopTab.value,
                  onConnect: controller.changeTopTab,
                ),
              ),
              centerTitle: true,
              backgroundColor: Colors.white,
              elevation: 1,
            ),
          ];
        },
        body: Obx(() {
          return controller.currentTopTab.value == 0
              ? const UsersListView()
              : const ChatHistoryView();
        }),
      ),
    );
  }
}
