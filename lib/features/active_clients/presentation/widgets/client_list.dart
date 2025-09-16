import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:message_helper_project/core/di/di_container.dart';
import 'package:message_helper_project/core/recources/dimensions.dart';
import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';
import 'package:message_helper_project/features/active_clients/presentation/bloc/home_bloc.dart';
import 'package:message_helper_project/features/active_clients/presentation/widgets/client_action_pane.dart';
import 'package:message_helper_project/features/ui_kit/app_base_card.dart';

class ClientList extends StatefulWidget {
  final ListType listType;
  const ClientList({super.key, required this.listType});

  @override
  State<ClientList> createState() => _ClientListState();
}

class _ClientListState extends State<ClientList> {
  final bloc = getIt<HomeBloc>();

  @override
  void initState() {
    bloc.add(HomeEvent.fetchClients(listType: widget.listType));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        final clients = widget.listType.clients(bloc);
        return Padding(
          padding: const EdgeInsets.all(Dimensions.unit2),
          child: ListView.separated(
            separatorBuilder:
                (context, index) => const SizedBox(height: Dimensions.unit),
            itemBuilder: (context, index) {
              final client = clients[index];
              return Slidable(
                key: ValueKey(client.id),
                startActionPane: ClientActionPane(
                  context: context,
                  onDelete:
                      () => bloc.add(HomeEvent.deleteClient(client: client)),
                  onArchive:
                      () => bloc.add(HomeEvent.archiveClient(client: client)),
                  onActive:
                      () => bloc.add(HomeEvent.activateClient(client: client)),
                  listType: widget.listType,
                ),
                child: AppBaseCard(
                  padding: const EdgeInsets.symmetric(
                    vertical: Dimensions.unit0_5,
                  ),
                  child: ListTile(
                    title: Text('${client.surname}  ${client.name}'),
                    trailing:
                        widget.listType == ListType.active
                            ? SizedBox(
                              height: Dimensions.unit3,
                              width: Dimensions.unit3,
                              child: Checkbox(value: false, onChanged: (s) {}),
                            )
                            : const SizedBox.shrink(),
                  ),
                ),
              );
            },
            itemCount: clients.length,
          ),
        );
      },
    );
  }
}
