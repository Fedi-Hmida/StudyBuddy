import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/subject.dart';
import '../cubit/subject_cubit.dart';
import '../cubit/subject_state.dart';
import '../widgets/status_badge.dart';

class SubjectDetailPage extends StatefulWidget {
  final String subjectId;

  const SubjectDetailPage({
    super.key,
    required this.subjectId,
  });

  @override
  State<SubjectDetailPage> createState() => _SubjectDetailPageState();
}

class _SubjectDetailPageState extends State<SubjectDetailPage> {
  Subject? _subject;
  final _notesController = TextEditingController();
  bool _notesChanged = false;

  @override
  void initState() {
    super.initState();
    _loadSubjectDetail();
  }

  void _loadSubjectDetail() async {
    // In a real implementation, you would fetch the specific subject
    // For now, we'll get it from the cubit's state
    final state = context.read<SubjectCubit>().state;
    if (state is SubjectsLoaded) {
      final subject = state.subjects.firstWhere(
        (s) => s.id == widget.subjectId,
        orElse: () => state.subjects.first,
      );
      setState(() {
        _subject = subject;
        _notesController.text = subject.notes;
      });
    }
    
    _notesController.addListener(() {
      setState(() {
        _notesChanged = _notesController.text != (_subject?.notes ?? '');
      });
    });
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _updateStatus(String newStatus) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Status'),
        content: Text('Change status to ${_getStatusLabel(newStatus)}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context
                  .read<SubjectCubit>()
                  .updateSubjectStatus(widget.subjectId, newStatus);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _getStatusColor(newStatus),
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _saveNotes() {
    context
        .read<SubjectCubit>()
        .updateSubjectNotes(widget.subjectId, _notesController.text.trim());
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'todo':
        return AppColors.todoRed;
      case 'doing':
        return AppColors.doingYellow;
      case 'done':
        return AppColors.doneGreen;
      default:
        return Colors.grey;
    }
  }

  String _getStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'todo':
        return 'To Do';
      case 'doing':
        return 'Doing';
      case 'done':
        return 'Done';
      default:
        return status;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_subject == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Subject Detail'),
          backgroundColor: AppColors.studentPrimary,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_subject!.name),
        backgroundColor: AppColors.studentPrimary,
      ),
      body: BlocListener<SubjectCubit, SubjectState>(
        listener: (context, state) {
          if (state is SubjectOperationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
            // Reload subject detail
            _loadSubjectDetail();
          } else if (state is SubjectError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildInfoCard(),
              const SizedBox(height: 16),
              _buildStatusChangeCard(),
              const SizedBox(height: 16),
              _buildNotesCard(),
              const SizedBox(height: 16),
              _buildHistoryCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _subject!.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (_subject!.description != null &&
                _subject!.description!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                _subject!.description!,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                const Text(
                  'Status: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                StatusBadge(status: _subject!.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text(
                  'Priority: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getPriorityColor(_subject!.priority)
                        .withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getPriorityColor(_subject!.priority),
                    ),
                  ),
                  child: Text(
                    _subject!.priority.toUpperCase(),
                    style: TextStyle(
                      color: _getPriorityColor(_subject!.priority),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            if (_subject!.deadline != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Deadline: ${DateFormat('MMM dd, yyyy').format(_subject!.deadline!)}',
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Text(
              'Estimated Hours: ${_subject!.estimatedHours.toStringAsFixed(1)}',
            ),
            const SizedBox(height: 8),
            Text(
              'Created: ${DateFormat('MMM dd, yyyy').format(_subject!.createdAt)}',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            if (_subject!.lastModifiedBy != null) ...[
              const SizedBox(height: 4),
              Text(
                'Last modified: ${DateFormat('MMM dd, yyyy').format(_subject!.updatedAt)}',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChangeCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Update Progress',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatusButton('To Do', 'todo'),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatusButton('Doing', 'doing'),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatusButton('Done', 'done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusButton(String label, String value) {
    final isCurrentStatus = _subject!.status.toLowerCase() == value;
    final color = _getStatusColor(value);

    return ElevatedButton(
      onPressed: isCurrentStatus ? null : () => _updateStatus(value),
      style: ElevatedButton.styleFrom(
        backgroundColor: isCurrentStatus ? color : Colors.white,
        foregroundColor: isCurrentStatus ? Colors.white : color,
        side: BorderSide(color: color, width: 2),
        padding: const EdgeInsets.symmetric(vertical: 12),
        elevation: isCurrentStatus ? 4 : 0,
      ),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildNotesCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Notes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _notesController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Add personal notes here...',
                border: OutlineInputBorder(),
              ),
            ),
            if (_notesChanged) ...[
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _saveNotes,
                icon: const Icon(Icons.save),
                label: const Text('Save Notes'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.studentPrimary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Progress History',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'History tracking coming soon',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
