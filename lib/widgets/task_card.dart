// lib/widgets/task_card.dart

import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../utils/app_theme.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final priorityColor = _priorityColor(task.priority);

    return Dismissible(
      key: Key(task.id),
      direction: DismissDirection.endToStart,
      // Returns false so the item stays in the list;
      // onDelete() opens the confirm dialog which handles actual removal.
      confirmDismiss: (_) async {
        onDelete();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          color: AppTheme.errorRed.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.delete_rounded, color: AppTheme.errorRed, size: 28),
            SizedBox(height: 4),
            Text(
              'Delete',
              style: TextStyle(
                color: AppTheme.errorRed,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: task.isCompleted
              ? Colors.grey.withOpacity(0.06)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border(left: BorderSide(color: priorityColor, width: 4)),
          boxShadow: task.isCompleted
              ? []
              : [
            BoxShadow(
              color: AppTheme.primaryPurple.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onEdit,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Checkbox
                  GestureDetector(
                    onTap: onToggle,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: task.isCompleted
                            ? AppTheme.primaryPurple
                            : Colors.transparent,
                        border: Border.all(
                          color: task.isCompleted
                              ? AppTheme.primaryPurple
                              : AppTheme.textGrey.withOpacity(0.4),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: task.isCompleted
                          ? const Icon(Icons.check_rounded,
                          color: Colors.white, size: 16)
                          : null,
                    ),
                  ),
                  const SizedBox(width: 14),
                  // Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                task.title,
                                style: TextStyle(
                                  color: task.isCompleted
                                      ? AppTheme.textGrey
                                      : AppTheme.textDark,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  decoration: task.isCompleted
                                      ? TextDecoration.lineThrough
                                      : null,
                                  decorationColor: AppTheme.textGrey,
                                ),
                              ),
                            ),
                            _priorityBadge(task.priority),
                          ],
                        ),
                        if (task.description.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            task.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppTheme.textGrey.withOpacity(0.8),
                              fontSize: 13,
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            _chip(
                              _categoryEmoji(task.category) +
                                  ' ' +
                                  _categoryLabel(task.category),
                              AppTheme.primaryPurple.withOpacity(0.08),
                              AppTheme.primaryPurple,
                            ),
                            if (task.dueDate != null) ...[
                              const SizedBox(width: 8),
                              _chip(
                                '📅 ${task.dueDate!.day}/${task.dueDate!.month}',
                                _isDueSoon(task.dueDate!)
                                    ? AppTheme.errorRed.withOpacity(0.1)
                                    : AppTheme.surfaceLight,
                                _isDueSoon(task.dueDate!)
                                    ? AppTheme.errorRed
                                    : AppTheme.textGrey,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Explicit delete icon button
                  GestureDetector(
                    onTap: onDelete,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Icon(
                        Icons.delete_outline_rounded,
                        color: AppTheme.errorRed.withOpacity(0.55),
                        size: 20,
                      ),
                    ),
                  ),
                  // Edit chevron
                  GestureDetector(
                    onTap: onEdit,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Icon(
                        Icons.chevron_right_rounded,
                        color: AppTheme.textGrey.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _priorityBadge(TaskPriority priority) {
    final color = _priorityColor(priority);
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _chip(String text, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  bool _isDueSoon(DateTime date) {
    return date.isBefore(DateTime.now().add(const Duration(days: 1)));
  }

  Color _priorityColor(TaskPriority p) {
    switch (p) {
      case TaskPriority.low:
        return AppTheme.successGreen;
      case TaskPriority.medium:
        return AppTheme.warningAmber;
      case TaskPriority.high:
        return AppTheme.errorRed;
    }
  }

  String _categoryEmoji(TaskCategory c) {
    const emojis = ['🏠', '💼', '💪', '🛒', '📌'];
    return emojis[c.index];
  }

  String _categoryLabel(TaskCategory c) {
    const labels = ['Personal', 'Work', 'Health', 'Shopping', 'Other'];
    return labels[c.index];
  }
}
