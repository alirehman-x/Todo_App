import 'package:flutter/material.dart';
import '../constants.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ToDoTile extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? onDelete;

  const ToDoTile({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSizes.paddingSmall,
        left: AppSizes.paddingMedium,
        right: AppSizes.paddingMedium,
      ),
      child: Slidable(
        
        endActionPane: ActionPane(motion: StretchMotion(), children:[SlidableAction(onPressed: onDelete,icon: Icons.delete,backgroundColor: AppColors.error,borderRadius: BorderRadius.circular(AppSizes.radiusMedium),)]),
        child: Container(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
            boxShadow: const [
              AppShadows.softShadow,
            ],
            border: Border.all(
              color: taskCompleted
                  ? AppColors.success.withValues(alpha: 0.4)
                  : AppColors.border,
              width: 1.5,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Checkbox(
                value: taskCompleted,
                onChanged: onChanged,
              ),
        
              const SizedBox(width: 12),
        
              /// Task Text
              Expanded(
                child: Text(
                  taskName,
                  style: TextStyle(
                    fontSize: AppSizes.textLarge,
                    fontWeight: FontWeight.w600,
                    color: taskCompleted
                        ? AppColors.textSecondary
                        : AppColors.textPrimary,
                    decoration: taskCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
