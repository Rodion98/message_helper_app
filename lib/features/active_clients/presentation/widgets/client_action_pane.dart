import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:message_helper_project/core/recources/dimensions.dart';
import 'package:message_helper_project/core/theme/theme_extensions.dart';
import 'package:message_helper_project/features/active_clients/domain/entity/client_entity.dart';

class ClientActionPane extends ActionPane {
  ClientActionPane({
    super.key,
    required ListType listType,
    VoidCallback? onDelete,
    VoidCallback? onArchive,
    VoidCallback? onActive,
    required BuildContext context,
  }) : super(
         motion: const ScrollMotion(),
         extentRatio: 0.48,
         children: switch (listType) {
           ListType.active => [
             SlidableAction(
               onPressed: (ctx) {
                 onDelete?.call();
                 Slidable.of(ctx)?.close();
               },
               icon: Icons.delete,
               label: 'Удалить',
               backgroundColor: context.designColors.stateDanger,
               foregroundColor: context.designColors.textIconInverse,
               borderRadius: BorderRadius.circular(Dimensions.unit2),
               padding: const EdgeInsets.symmetric(
                 horizontal: Dimensions.unit0_5,
               ),
             ),
             const SizedBox(width: Dimensions.unit0_5),
             SlidableAction(
               onPressed: (ctx) {
                 onArchive?.call();
                 Slidable.of(ctx)?.close();
               },
               icon: Icons.archive,
               label: 'В архив',
               backgroundColor: context.designColors.statePositive,
               foregroundColor: context.designColors.textIconInverse,
               borderRadius: BorderRadius.circular(Dimensions.unit2),
               padding: const EdgeInsets.symmetric(
                 horizontal: Dimensions.unit0_5,
               ),
             ),
             const SizedBox(width: Dimensions.unit0_5),
           ],
           ListType.archive => [
             SlidableAction(
               onPressed: (ctx) {
                 onDelete?.call();
                 Slidable.of(ctx)?.close();
               },
               icon: Icons.delete,
               label: 'Удалить',
               backgroundColor: context.designColors.stateDanger,
               foregroundColor: context.designColors.textIconInverse,
               borderRadius: BorderRadius.circular(Dimensions.unit2),
               padding: const EdgeInsets.symmetric(
                 horizontal: Dimensions.unit0_5,
               ),
             ),
             const SizedBox(width: Dimensions.unit0_5),
             SlidableAction(
               onPressed: (ctx) {
                 onActive?.call();
                 Slidable.of(ctx)?.close();
               },
               icon: Icons.local_activity,
               label: 'Активировать',
               backgroundColor: context.designColors.blue,
               foregroundColor: context.designColors.textIconInverse,
               borderRadius: BorderRadius.circular(Dimensions.unit2),
               padding: const EdgeInsets.symmetric(
                 horizontal: Dimensions.unit0_5,
               ),
             ),
             const SizedBox(width: Dimensions.unit0_5),
           ],
         },
       );
}
