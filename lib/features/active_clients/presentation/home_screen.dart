import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:message_helper_project/core/di/di_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';
import 'package:message_helper_project/features/active_clients/presentation/bloc/home_bloc.dart';
import 'package:message_helper_project/features/active_clients/presentation/widgets/client_list.dart';
import 'package:message_helper_project/features/active_clients/presentation/widgets/floating_button.dart';
import 'package:message_helper_project/features/active_clients/presentation/widgets/home_screen_app_bar.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final _tabController = TabController(length: 2, vsync: this);
  final bloc = getIt<HomeBloc>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: Scaffold(
        floatingActionButton: const FloatingButton(),
        appBar: HomeScreenAppBar(tabController: _tabController),
        body: TabBarView(
          controller: _tabController,
          children: const [
            ClientList(listType: ListType.active),
            ClientList(listType: ListType.archive),
          ],
        ),
      ),
    );
  }
}
