import 'package:flutter/material.dart';
import 'package:message_helper_project/core/di/di_container.dart';
import 'package:message_helper_project/core/recources/dimensions.dart';
import 'package:message_helper_project/core/theme/theme_extensions.dart';
import 'package:message_helper_project/features/active_clients/presentation/bloc/home_bloc.dart';
import 'package:message_helper_project/features/ui_kit/app_base_card.dart';
import 'package:message_helper_project/features/ui_kit/app_text_form_field.dart';
import 'package:message_helper_project/features/ui_kit/secondary_button.dart';

class AddClientContent extends StatefulWidget {
  const AddClientContent({super.key});

  @override
  State<AddClientContent> createState() => _AddClientContentState();
}

class _AddClientContentState extends State<AddClientContent> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController surnameController = TextEditingController();
  final bloc = getIt<HomeBloc>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: AppBaseCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Text(
              'Добавить нового клиента',
              style: context.typography.headingMedium,
            ),
            const SizedBox(height: Dimensions.unit2_5),
            AppTextFormField(
              controller: nameController,
              labelText: 'Введите имя',
              keyboardType: TextInputType.text,
            ),
            const SizedBox(height: Dimensions.unit1_5),
            AppTextFormField(
              controller: surnameController,
              labelText: 'Введите фамилию',
              keyboardType: TextInputType.text,
            ),
            const SizedBox(height: Dimensions.unit2),
            SecondaryButton(
              title: 'Добавить',
              onTap:
                  () => bloc.add(
                    HomeEvent.addClient(
                      name: nameController.text,
                      surname: surnameController.text,
                    ),
                  ),
            ),
            const SizedBox(height: Dimensions.unit1_5),
          ],
        ),
      ),
    );
  }
}
