import 'package:flutter/material.dart';
import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';
import 'package:message_helper_project/features/active_clients/presentation/widgets/segmented_item.dart';

class HomeScreenAppBar extends StatefulWidget implements PreferredSizeWidget {
  final TabController tabController;
  const HomeScreenAppBar({super.key, required this.tabController});

  @override
  State<HomeScreenAppBar> createState() => _HomeScreenAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _HomeScreenAppBarState extends State<HomeScreenAppBar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: AnimatedBuilder(
        animation: widget.tabController,

        builder: (_, __) {
          const types = [ListType.active, ListType.archive];
          return Text(types[widget.tabController.index].titleForAppBar);
        },
      ),
      actions: [
        SegmentedTabBar(
          controller: widget.tabController,
          height: 40,
          items: const [
            SegmentItem(icon: Icons.local_activity_rounded),
            SegmentItem(icon: Icons.archive_rounded),
          ],
        ),
      ],
    );
  }
}
