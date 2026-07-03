// lib/screens/add_edit_task_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../utils/app_theme.dart';

class AddEditTaskScreen extends StatefulWidget {
  final Task? task;
  const AddEditTaskScreen({super.key, this.task});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  TaskPriority _priority = TaskPriority.medium;
  TaskCategory _category = TaskCategory.personal;
  DateTime? _dueDate;
  bool _isSaving = false;

  bool get _isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _titleController.text = widget.task!.title;
      _descController.text = widget.task!.description;
      _priority = widget.task!.priority;
      _category = widget.task!.category;
      _dueDate = widget.task!.dueDate;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 180,
              decoration: const BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          _buildCard(children: [
                            _label('Task Title *'),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _titleController,
                              maxLength: 80,
                              decoration: const InputDecoration(
                                hintText: 'What needs to be done?',
                                prefixIcon:
                                Icon(Icons.title_rounded,
                                    color: AppTheme.primaryPurple),
                              ),
                              style: const TextStyle(
                                  color: AppTheme.textDark,
                                  fontWeight: FontWeight.w500),
                              validator: (v) =>
                              (v == null || v.trim().isEmpty)
                                  ? 'Please enter a task title'
                                  : null,
                            ),
                            const SizedBox(height: 16),
                            _label('Description'),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _descController,
                              maxLines: 3,
                              maxLength: 200,
                              decoration: const InputDecoration(
                                hintText: 'Add more details (optional)...',
                                prefixIcon:
                                Icon(Icons.notes_rounded,
                                    color: AppTheme.primaryPurple),
                                alignLabelWithHint: true,
                              ),
                              style: const TextStyle(color: AppTheme.textDark),
                            ),
                          ]),
                          const SizedBox(height: 16),
                          _buildCard(children: [
                            _label('Priority'),
                            const SizedBox(height: 12),
                            _buildPrioritySelector(),
                          ]),
                          const SizedBox(height: 16),
                          _buildCard(children: [
                            _label('Category'),
                            const SizedBox(height: 12),
                            _buildCategorySelector(),
                          ]),
                          const SizedBox(height: 16),
                          _buildCard(children: [
                            _label('Due Date'),
                            const SizedBox(height: 12),
                            _buildDueDatePicker(),
                          ]),
                          const SizedBox(height: 28),
                          _buildSaveButton(),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              _isEditing ? 'Edit Task' : 'New Task',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryPurple.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppTheme.textDark,
        fontWeight: FontWeight.w600,
        fontSize: 15,
      ),
    );
  }

  Widget _buildPrioritySelector() {
    final priorities = [
      (_priorityLabel(0), AppTheme.successGreen, TaskPriority.low),
      (_priorityLabel(1), AppTheme.warningAmber, TaskPriority.medium),
      (_priorityLabel(2), AppTheme.errorRed, TaskPriority.high),
    ];

    return Row(
      children: priorities.map((p) {
        final isSelected = _priority == p.$3;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _priority = p.$3),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? p.$2.withOpacity(0.15)
                    : Colors.grey.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? p.$2 : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    isSelected
                        ? Icons.flag_rounded
                        : Icons.flag_outlined,
                    color: isSelected ? p.$2 : AppTheme.textGrey,
                    size: 20,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    p.$1,
                    style: TextStyle(
                      color: isSelected ? p.$2 : AppTheme.textGrey,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCategorySelector() {
    final categories = [
      ('Personal', '🏠', TaskCategory.personal),
      ('Work', '💼', TaskCategory.work),
      ('Health', '💪', TaskCategory.health),
      ('Shopping', '🛒', TaskCategory.shopping),
      ('Other', '📌', TaskCategory.other),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories.map((cat) {
        final isSelected = _category == cat.$3;
        return GestureDetector(
          onTap: () => setState(() => _category = cat.$3),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.primaryPurple.withOpacity(0.12)
                  : Colors.grey.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppTheme.primaryPurple
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(cat.$2, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 6),
                Text(
                  cat.$1,
                  style: TextStyle(
                    color: isSelected
                        ? AppTheme.primaryPurple
                        : AppTheme.textGrey,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDueDatePicker() {
    return InkWell(
      onTap: _pickDueDate,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.surfaceLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _dueDate != null
                ? AppTheme.primaryPurple
                : const Color(0xFFE0D6FF),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today_rounded,
              color: _dueDate != null
                  ? AppTheme.primaryPurple
                  : AppTheme.textGrey,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              _dueDate != null
                  ? '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}'
                  : 'No due date set',
              style: TextStyle(
                color: _dueDate != null
                    ? AppTheme.textDark
                    : AppTheme.textGrey,
                fontWeight: _dueDate != null
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
            const Spacer(),
            if (_dueDate != null)
              GestureDetector(
                onTap: () => setState(() => _dueDate = null),
                child: const Icon(Icons.close_rounded,
                    color: AppTheme.textGrey, size: 18),
              )
            else
              const Icon(Icons.chevron_right_rounded,
                  color: AppTheme.textGrey),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: ElevatedButton(
          onPressed: _isSaving ? null : _saveTask,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            backgroundColor: AppTheme.primaryPurple,
          ),
          child: _isSaving
              ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _isEditing ? Icons.save_rounded : Icons.add_rounded,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                _isEditing ? 'Save Changes' : 'Create Task',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.primaryPurple,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppTheme.textDark,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  Future<void> _saveTask() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final provider = context.read<TaskProvider>();

    if (_isEditing) {
      final updated = widget.task!.copyWith(
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
        priority: _priority,
        category: _category,
        dueDate: _dueDate,
      );
      await provider.updateTask(updated);
    } else {
      await provider.addTask(
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
        priority: _priority,
        category: _category,
        dueDate: _dueDate,
      );
    }

    if (mounted) {
      setState(() => _isSaving = false);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing
              ? '✅ Task updated successfully!'
              : '🎉 Task created successfully!'),
          backgroundColor: AppTheme.successGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  String _priorityLabel(int index) {
    return ['Low', 'Medium', 'High'][index];
  }
}
