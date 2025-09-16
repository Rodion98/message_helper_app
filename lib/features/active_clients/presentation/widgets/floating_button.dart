import 'package:flutter/material.dart';
import 'package:message_helper_project/core/recources/dimensions.dart';
import 'package:message_helper_project/core/theme/theme_extensions.dart';
import 'package:message_helper_project/features/active_clients/presentation/widgets/add_client_content.dart';

class FloatingButton extends StatelessWidget {
  const FloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed:
          () => showDialog(
            context: context,
            builder: (context) => const AddClientContent(),
          ),
      backgroundColor: context.designColors.statePositive,
      child: const Icon(Icons.add, size: Dimensions.unit4),
    );
  }
}
