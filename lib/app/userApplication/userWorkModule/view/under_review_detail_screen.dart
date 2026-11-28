// ignore_for_file: deprecated_member_use, duplicate_ignore

import 'package:flutter/material.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/model/project_team_task.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/mesage_snack_bar.dart';
// keep your imports: AllTask, ShowTaostMessage

class UnderReviewDetailScreen extends StatefulWidget {
  final AllTask task;
  final String? submissionMessage;
  final String? submittedBy;
  final List<String> attachments; // file names or URLs

  const UnderReviewDetailScreen({
    super.key,
    required this.task,
    this.submissionMessage,
    this.submittedBy,
    this.attachments = const [],
  });

  @override
  State<UnderReviewDetailScreen> createState() =>
      _UnderReviewDetailScreenState();
}

class _UnderReviewDetailScreenState extends State<UnderReviewDetailScreen> {
  final TextEditingController _remark = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _remark.dispose();
    super.dispose();
  }

  String _val(String? v) => (v == null || v.trim().isEmpty) ? '-' : v.trim();

  Color _priorityColor(String? s) {
    final v = (s ?? '').toLowerCase();
    if (v.contains('high') || v.contains('urgent')) return Colors.red;
    if (v.contains('medium')) return Colors.orange;
    if (v.contains('low')) return Colors.green;
    return Colors.blueGrey;
  }

  IconData _fileIcon(String path) {
    final ext = path.split('.').last.toLowerCase();
    if (ext == 'pdf') return Icons.picture_as_pdf;
    if (['doc', 'docx'].contains(ext)) return Icons.description;
    if (['xls', 'xlsx', 'csv'].contains(ext)) return Icons.table_chart;
    if (['jpg', 'jpeg', 'png'].contains(ext)) return Icons.image;
    return Icons.insert_drive_file;
  }

  // ------------------------------------------------------------------
  // ACTIONS  (connect these to your provider / API)
  // ------------------------------------------------------------------
  Future<void> _decide({required bool approve}) async {
    FocusScope.of(context).unfocus();

    if (!approve && _remark.text.trim().isEmpty) {
      ShowTaostMessage.toastMessage(
          context, "Please add a remark before rejecting");
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(approve ? "Approve task?" : "Reject task?"),
        content: Text(approve
            ? "This will mark the task as approved."
            : "The task will be sent back with your remark."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel")),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(approve ? "Approve" : "Reject")),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _busy = true);
    try {
      // TODO: call your provider, e.g.
      // await context.read<UserProjectProvider>().reviewTask(
      //   taskId: widget.task.taskId!,
      //   approved: approve,
      //   remark: _remark.text.trim(),
      // );
      if (!mounted) return;
      ShowTaostMessage.toastMessage(
          context, approve ? "Task approved" : "Task rejected");
      Navigator.pop(context, approve); // return result to previous screen
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // ------------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final task = widget.task;

    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        appBar: AppBar(
          title: const Text("Under Review"),
          centerTitle: true,
          elevation: 0,
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.all(16),
            children: [
              _headerCard(task),
              const SizedBox(height: 12),
              _submissionCard(task),
              const SizedBox(height: 12),
              _descriptionCard(task),
              const SizedBox(height: 12),
              _infoCard(task),
              const SizedBox(height: 12),
             // _reviewCard(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------------
  // SECTIONS
  // ------------------------------------------------------------------
  Widget _card({required Widget child, String? title, IconData? icon}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Row(children: [
              if (icon != null) Icon(icon, size: 18, color: Colors.indigo),
              if (icon != null) const SizedBox(width: 8),
              Text(title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700)),
            ]),
            const Divider(height: 20),
          ],
          child,
        ],
      ),
    );
  }

  Widget _chip(String label, Color color, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) Icon(icon, size: 14, color: color),
        if (icon != null) const SizedBox(width: 4),
        Text(label,
            style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w700, color: color)),
      ]),
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          const SizedBox(width: 10),
          SizedBox(
            width: 105,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54)),
          ),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _headerCard(AllTask task) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_val(task.taskName),
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _chip("Under Review", Colors.purple, icon: Icons.hourglass_top),
            _chip("Priority: ${_val(task.taskPriorityStatus)}",
                _priorityColor(task.taskPriorityStatus),
                icon: Icons.priority_high),
          ]),
        ],
      ),
    );
  }

  Widget _submissionCard(AllTask task) {
    final msg = (widget.submissionMessage ?? '').trim();
    return _card(
      title: "Submission",
      icon: Icons.assignment_turned_in_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _row(Icons.person_outline, "Submitted by",
              _val(widget.submittedBy ?? task.assignedTo?.userName)),
          _row(Icons.schedule, "Submitted on", _val(task.submitDate)),
          const SizedBox(height: 8),
          const Text("Message",
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54)),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(msg.isEmpty ? "No message provided." : msg,
                style: const TextStyle(fontSize: 14, height: 1.4)),
          ),
          const SizedBox(height: 14),
          Text("Attachments (${widget.attachments.length})",
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54)),
          const SizedBox(height: 6),
          if (widget.attachments.isEmpty)
            const Text("No attachments.",
                style: TextStyle(fontSize: 13, color: Colors.grey))
          else
            for (final f in widget.attachments)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(children: [
                  Icon(_fileIcon(f), size: 28, color: Colors.indigo),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(f.split('/').last,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13)),
                  ),
                  // TODO: open / download the file
                  const Icon(Icons.open_in_new, size: 18, color: Colors.grey),
                ]),
              ),
        ],
      ),
    );
  }

  Widget _descriptionCard(AllTask task) {
    return _card(
      title: "Task Description",
      icon: Icons.notes,
      child: Text(_val(task.taskDescription),
          style:
              TextStyle(fontSize: 14, height: 1.4, color: Colors.grey.shade800)),
    );
  }

  Widget _infoCard(AllTask task) {
    return _card(
      title: "Task Information",
      icon: Icons.info_outline,
      child: Column(children: [
        _row(Icons.folder_outlined, "Project", _val(task.project?.projectName)),
        _row(Icons.groups_outlined, "Team", _val(task.team?.teamName)),
        _row(Icons.person_outline, "Assigned to",
            _val(task.assignedTo?.userName)),
        _row(Icons.person_add_alt_1_outlined, "Created by",
            _val(task.createdBy?.userName)),
        _row(Icons.play_circle_outline, "Allotment", _val(task.allotmentDate)),
        _row(Icons.event_available_outlined, "Due date",
            _val(task.completionDate)),
        _row(Icons.history, "Created at", _val(task.createdAt)),
      ]),
    );
  }

  Widget _reviewCard() {
    return _card(
      title: "Your Review",
      icon: Icons.rate_review_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _remark,
            minLines: 3,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: "Remark",
              hintText: "Required when rejecting",
              alignLabelWithHint: true,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 16),
          if (_busy)
            const Center(child: CircularProgressIndicator())
          else
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    minimumSize: const Size.fromHeight(46),
                  ),
                  icon: const Icon(Icons.close),
                  label: const Text("Reject"),
                  onPressed: () => _decide(approve: false),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size.fromHeight(46),
                  ),
                  icon: const Icon(Icons.check),
                  label: const Text("Approve"),
                  onPressed: () => _decide(approve: true),
                ),
              ),
            ]),
        ],
      ),
    );
  }
}