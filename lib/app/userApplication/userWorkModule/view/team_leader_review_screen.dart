import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/controller/user_project_provider.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/model/user_task_review_response_model.dart';
import 'package:url_launcher/url_launcher.dart';

// class TeamLeaderReviewScreen extends StatelessWidget {
//   final String teamName;
//   final int projectUid;
//   final int teamUid;
//   //final int userUid;

//   const TeamLeaderReviewScreen({
//     super.key,
//     required this.teamName,
//     required this.projectUid,
//     required this.teamUid,
//     //required this.userUid,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Review tasks • $teamName')),
//       body: Consumer<UserProjectProvider>(
//         builder: (context, pro, _) {
//           final list = pro.reviewListFor(userUid, projectUid, teamUid);

//           return RefreshIndicator(
//             onRefresh: () => pro.fatchReviewTaskCon(projectUid, teamUid),
//             child: pro.isReviewTask && list.isEmpty
//                 ? ListView(children: const [
//                     SizedBox(height: 200),
//                     Center(child: CircularProgressIndicator()),
//                   ])
//                 : list.isEmpty
//                     ? ListView(children: const [
//                         SizedBox(height: 200),
//                         Center(child: Text('Nothing to review 🎉')),
//                       ])
//                     : ListView.builder(
//                         physics: const AlwaysScrollableScrollPhysics(),
//                         padding: const EdgeInsets.all(8),
//                         itemCount: list.length,
//                         itemBuilder: (_, i) => _ReviewCard(item: list[i]),
//                       ),
//           );
//         },
//       ),
//     );
//   }
// }

// class _ReviewCard extends StatefulWidget {
//   final TaskData item;
//   const _ReviewCard({required this.item});

//   @override
//   State<_ReviewCard> createState() => _ReviewCardState();
// }

// class _ReviewCardState extends State<_ReviewCard> {
//   bool _busy = false;

//   Color _priorityColor(String p) {
//     switch (p.toLowerCase()) {
//       case 'high':
//         return Colors.red;
//       case 'medium':
//         return Colors.amber.shade800;
//       default:
//         return Colors.green;
//     }
//   }

//   Future<void> _decide(bool approved) async {
//     String? comment;
//     if (!approved) {
//       comment = await _askComment();
//       if (comment == null) return; // cancelled
//     }
//     // setState(() => _busy = true);
//     // final ok = await context.read<UserProjectProvider>().submitReviewDecision(
//     //       taskId: widget.item.task.taskId,
//     //       approved: approved,
//     //       comment: comment,
//     //     );
//     // if (!mounted) return;
//     // setState(() => _busy = false);
//     // ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//     //   content: Text(ok
//     //       ? (approved ? 'Task approved' : 'Sent back for revision')
//     //       : 'Action failed. Please try again.'),
//     // ));
//   }

//   Future<String?> _askComment() {
//     final c = TextEditingController();
//     return showDialog<String>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Request revision'),
//         content: TextField(
//           controller: c,
//           maxLines: 4,
//           decoration: const InputDecoration(
//             hintText: 'What needs to change?',
//             border: OutlineInputBorder(),
//           ),
//         ),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
//           FilledButton(
//             onPressed: () {
//               if (c.text.trim().isEmpty) return;
//               Navigator.pop(ctx, c.text.trim());
//             },
//             child: const Text('Send back'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final t = widget.item.task;
//     final pColor = _priorityColor(t.taskPriorityStatus);
//     final files = widget.item.files ?? [];

//     return Card(
//       elevation: 2,
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: Text(t.taskName,
//                       style: const TextStyle(
//                           fontSize: 15, fontWeight: FontWeight.w700)),
//                 ),
//                 Chip(
//                   label: Text(t.taskPriorityStatus,
//                       style: TextStyle(fontSize: 10, color: pColor)),
//                   backgroundColor: pColor.withValues(alpha: 0.15),
//                   visualDensity: VisualDensity.compact,
//                   padding: EdgeInsets.zero,
//                 ),
//               ],
//             ),
//             if (t.taskDescription.isNotEmpty) ...[
//               const SizedBox(height: 4),
//               Text(t.taskDescription,
//                   maxLines: 3,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(fontSize: 12, color: Colors.grey[700])),
//             ],
//             const Divider(height: 20),
//             _info(Icons.person, 'Submitted by', widget.item.submittedBy.name),
//             _info(Icons.assignment_ind, 'Assigned to', t.assignedTo.userName),
//             _info(Icons.folder, 'Project', t.project.projectName),
//             _info(Icons.event, 'Due', t.completionDate),
//             _info(Icons.schedule, 'Submitted on', widget.item.submitDate),
//             if (widget.item.taskSubmitMessage.isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.withValues(alpha: 0.12),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text(widget.item.taskSubmitMessage,
//                     style: const TextStyle(fontSize: 12)),
//               ),
//             ],
//             if (files.isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Wrap(
//                 spacing: 6,
//                 runSpacing: 4,
//                 children: files
//                     .map((f) => ActionChip(
//                           avatar: Icon(
//                               f.mimeType.startsWith('image')
//                                   ? Icons.image
//                                   : Icons.attach_file,
//                               size: 16),
//                           label: Text('File ${f.fileIdd}',
//                               style: const TextStyle(fontSize: 11)),
//                           onPressed: () {
//                             // TODO: open f.fileUrll (url_launcher / image viewer)
//                           },
//                         ))
//                     .toList(),
//               ),
//             ],
//             const SizedBox(height: 12),
//             _busy
//                 ? const Center(child: CircularProgressIndicator())
//                 : Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton.icon(
//                           onPressed: () => _decide(false),
//                           icon: const Icon(Icons.replay, color: Colors.orange),
//                           label: const Text('Revision'),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: FilledButton.icon(
//                           style: FilledButton.styleFrom(
//                               backgroundColor: Colors.green),
//                           onPressed: () => _decide(true),
//                           icon: const Icon(Icons.check),
//                           label: const Text('Approve'),
//                         ),
//                       ),
//                     ],
//                   ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _info(IconData icon, String label, String value) => Padding(
//         padding: const EdgeInsets.symmetric(vertical: 2),
//         child: Row(
//           children: [
//             Icon(icon, size: 14, color: Colors.grey),
//             const SizedBox(width: 6),
//             Text('$label: ',
//                 style: const TextStyle(fontSize: 11, color: Colors.grey)),
//             Expanded(
//               child: Text(value.isEmpty ? '-' : value,
//                   style: const TextStyle(
//                       fontSize: 12, fontWeight: FontWeight.w500)),
//             ),
//           ],
//         ),
//       );
// }
//==================================================================================
// class TeamLeaderReviewScreen extends StatelessWidget {
//   final String teamName;
//   final int projectUid;
//   final int teamUid;

//   const TeamLeaderReviewScreen({
//     super.key,
//     required this.teamName,
//     required this.projectUid,
//     required this.teamUid,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Review tasks • $teamName')),
//       body: Consumer<UserProjectProvider>(
//         builder: (context, pro, _) {
//           // Straight from taskReviewResponse.data (no filtering)
//           final list = pro.reviewList;

//           Widget body;
//           if (pro.isReviewTask && list.isEmpty) {
//             body = ListView(children: const [
//               SizedBox(height: 200),
//               Center(child: CircularProgressIndicator()),
//             ]);
//           } else if (pro.taskReviewResponse == null && pro.error != null) {
//             // Request failed (provider sets taskReviewResponse = null on error)
//             body = ListView(children: [
//               const SizedBox(height: 160),
//               const Icon(Icons.error_outline, size: 48, color: Colors.grey),
//               const SizedBox(height: 12),
//               Center(
//                   child: Text('Could not load tasks\n${pro.error}',
//                       textAlign: TextAlign.center)),
//               const SizedBox(height: 12),
//               Center(
//                 child: OutlinedButton.icon(
//                   onPressed: () => pro.fatchReviewTaskCon(projectUid, teamUid),
//                   icon: const Icon(Icons.refresh),
//                   label: const Text('Retry'),
//                 ),
//               ),
//             ]);
//           } else if (list.isEmpty) {
//             body = ListView(children: const [
//               SizedBox(height: 200),
//               Center(child: Text('Nothing to review 🎉')),
//             ]);
//           } else {
//             body = ListView.builder(
//               physics: const AlwaysScrollableScrollPhysics(),
//               padding: const EdgeInsets.all(8),
//               itemCount: list.length,
//               itemBuilder: (_, i) => _ReviewCard(
//                 key: ValueKey(list[i].taskSubmissionId),
//                 item: list[i],
//               ),
//             );
//           }

//           return RefreshIndicator(
//             onRefresh: () => pro.fatchReviewTaskCon(projectUid, teamUid),
//             child: body,
//           );
//         },
//       ),
//     );
//   }
// }

// class _ReviewCard extends StatefulWidget {
//   final TaskData item;
//   const _ReviewCard({super.key, required this.item});

//   @override
//   State<_ReviewCard> createState() => _ReviewCardState();
// }

// class _ReviewCardState extends State<_ReviewCard> {
//   bool _busy = false;

//   Color _priorityColor(String p) {
//     switch (p.toLowerCase()) {
//       case 'high':
//         return Colors.red;
//       case 'medium':
//         return Colors.amber.shade800;
//       default:
//         return Colors.green;
//     }
//   }

//   // "2026-10-13T16:47:19.867916" -> "2026-10-13 16:47"
//   String _formatDateTime(String s) {
//     if (s.length < 16) return s;
//     return s.substring(0, 16).replaceFirst('T', ' ');
//   }

//   Future<void> _openFile(FileModel f) async {
//     final uri = Uri.tryParse(f.fileUrll);
//     if (uri == null || f.fileUrll.isEmpty) {
//       _snack('File link not available');
//       return;
//     }
//     final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
//     if (!ok) _snack('Could not open file');
//   }

//   void _snack(String msg) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
//   }

//   //------------------------------------------
//   Future<void> _decide(bool approved) async {
//     String? comment;

//     if (!approved) {
//       comment = await _askComment();
//       if (comment == null) return; // Cancelled
//     }

//     if (!mounted) return;

//     final taskStatus = approved ? "COMPLETED" : "RESUBMITTED";
//     final submitStatus = approved ? "APPROVED" : "NOT_APPROVED";

//     final tojson = {
//       "taskSubmissionId": widget.item.taskSubmissionId,
//       "taskId": widget.item.task.taskId,
//       "taskStatus": taskStatus,
//       "submitStatus": submitStatus,
//       "submitMessage": comment,
//     };

//     setState(() => _busy = true);

//     try {
//       final ok = await context
//           .read<UserProjectProvider>()
//           .updateReviewTaskByTeamLeader(tojson);

//       if (!mounted) return;

//       _snack(
//         ok
//             ? (approved ? 'Task approved' : 'Sent back for revision')
//             : 'Action failed. Please try again.',
//       );

//       if (ok) {
//         // Refresh the review list here if your provider does not
//         // already refresh it after a successful update.
//        ///TODO HERE UPDATE LIST AFTER UPDATE TASK
//       }
//     } catch (e) {
//       if (!mounted) return;

//       _snack('Something went wrong. Please try again.');
//       debugPrint('Review decision failed: $e');
//     } finally {
//       if (mounted) {
//         setState(() => _busy = false);
//       }
//     }
//   }

// //-----------------------------------
//   Future<String?> _askComment() {
//     final c = TextEditingController();
//     return showDialog<String>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Request revision'),
//         content: TextField(
//           controller: c,
//           maxLines: 4,
//           autofocus: true,
//           decoration: const InputDecoration(
//             hintText: 'What needs to change?',
//             border: OutlineInputBorder(),
//           ),
//         ),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
//           FilledButton(
//             onPressed: () {
//               if (c.text.trim().isEmpty) return;
//               Navigator.pop(ctx, c.text.trim());
//             },
//             child: const Text('Send back'),
//           ),
//         ],
//       ),
//     ).whenComplete(c.dispose);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final item = widget.item;
//     final t = item.task;
//     final pColor = _priorityColor(t.taskPriorityStatus);
//     final files = item.files;

//     return Card(
//       elevation: 2,
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: Text(t.taskName,
//                       style: const TextStyle(
//                           fontSize: 15, fontWeight: FontWeight.w700)),
//                 ),
//                 Chip(
//                   label: Text(t.taskPriorityStatus,
//                       style: TextStyle(fontSize: 10, color: pColor)),
//                   backgroundColor: pColor.withValues(alpha: 0.15),
//                   side: BorderSide.none,
//                   visualDensity: VisualDensity.compact,
//                   padding: EdgeInsets.zero,
//                 ),
//               ],
//             ),
//             if (t.taskDescription.isNotEmpty) ...[
//               const SizedBox(height: 4),
//               Text(t.taskDescription,
//                   maxLines: 3,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(fontSize: 12, color: Colors.grey[700])),
//             ],
//             const Divider(height: 20),
//             _info(Icons.person, 'Submitted by', item.submittedBy.name),
//             _info(Icons.assignment_ind, 'Assigned to', t.assignedTo.userName),
//             _info(Icons.folder, 'Project', t.project.projectName),
//             _info(Icons.event, 'Due', t.completionDate),
//             _info(Icons.schedule, 'Submitted on',
//                 _formatDateTime(item.submitDate)),
//             if (item.taskSubmitMessage.isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.withValues(alpha: 0.12),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text(item.taskSubmitMessage,
//                     style: const TextStyle(fontSize: 12)),
//               ),
//             ],
//             if (files.isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Wrap(
//                 spacing: 6,
//                 runSpacing: 4,
//                 children: [
//                   for (var i = 0; i < files.length; i++)
//                     ActionChip(
//                       avatar: Icon(
//                           files[i].mimeType.startsWith('image')
//                               ? Icons.image
//                               : Icons.attach_file,
//                           size: 16),
//                       label: Text('Attachment ${i + 1}',
//                           style: const TextStyle(fontSize: 11)),
//                       onPressed: () => _openFile(files[i]),
//                     ),
//                 ],
//               ),
//             ],
//             const SizedBox(height: 12),
//             _busy
//                 ? const Center(child: CircularProgressIndicator())
//                 : Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton.icon(
//                           onPressed: () => _decide(false),
//                           icon: const Icon(Icons.replay, color: Colors.orange),
//                           label: const Text('Revision'),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: FilledButton.icon(
//                           style: FilledButton.styleFrom(
//                               backgroundColor: Colors.green),
//                           onPressed: () => _decide(true),
//                           icon: const Icon(Icons.check),
//                           label: const Text('Approved'),
//                         ),
//                       ),
//                     ],
//                   ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _info(IconData icon, String label, String value) => Padding(
//         padding: const EdgeInsets.symmetric(vertical: 2),
//         child: Row(
//           children: [
//             Icon(icon, size: 14, color: Colors.grey),
//             const SizedBox(width: 6),
//             Text('$label: ',
//                 style: const TextStyle(fontSize: 11, color: Colors.grey)),
//             Expanded(
//               child: Text(value.isEmpty ? '-' : value,
//                   style: const TextStyle(
//                       fontSize: 12, fontWeight: FontWeight.w500)),
//             ),
//           ],
//         ),
//       );
// }
class TeamLeaderReviewScreen extends StatelessWidget {
  final String teamName;
  final int projectUid;
  final int teamUid;

  const TeamLeaderReviewScreen({
    super.key,
    required this.teamName,
    required this.projectUid,
    required this.teamUid,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Review tasks • $teamName')),
      body: Consumer<UserProjectProvider>(
        builder: (context, pro, _) {
          // Straight from taskReviewResponse.data (no filtering)
          final list = pro.reviewList;

          Widget body;
          if (pro.isReviewTask && list.isEmpty) {
            body = ListView(children: const [
              SizedBox(height: 200),
              Center(child: CircularProgressIndicator()),
            ]);
          } else if (pro.taskReviewResponse == null && pro.error != null) {
            body = ListView(children: [
              const SizedBox(height: 160),
              const Icon(Icons.error_outline, size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              Center(
                  child: Text('Could not load tasks\n${pro.error}',
                      textAlign: TextAlign.center)),
              const SizedBox(height: 12),
              Center(
                child: OutlinedButton.icon(
                  onPressed: () => pro.fatchReviewTaskCon(projectUid, teamUid),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
              ),
            ]);
          } else if (list.isEmpty) {
            body = ListView(children: const [
              SizedBox(height: 200),
              Center(child: Text('Nothing to review 🎉')),
            ]);
          } else {
            body = ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(8),
              itemCount: list.length,
              itemBuilder: (_, i) => _ReviewCard(
                key: ValueKey(list[i].taskSubmissionId),
                item: list[i],
                // After a successful update, reload the list from the server
                onDecided: () => pro.fatchReviewTaskCon(projectUid, teamUid),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => pro.fatchReviewTaskCon(projectUid, teamUid),
            child: body,
          );
        },
      ),
    );
  }
}

class _ReviewCard extends StatefulWidget {
  final TaskData item;
  final Future<void> Function() onDecided;
  const _ReviewCard({super.key, required this.item, required this.onDecided});

  @override
  State<_ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends State<_ReviewCard> {
  bool _busy = false;

  Color _priorityColor(String p) {
    switch (p.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.amber.shade800;
      default:
        return Colors.green;
    }
  }

  // "2026-10-13T16:47:19.867916" -> "2026-10-13 16:47"
  String _formatDateTime(String s) {
    if (s.length < 16) return s;
    return s.substring(0, 16).replaceFirst('T', ' ');
  }

  Future<void> _openFile(FileModel f) async {
    final uri = Uri.tryParse(f.fileUrll);
    if (uri == null || f.fileUrll.isEmpty) {
      _snack('File link not available');
      return;
    }
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) _snack('Could not open file');
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _decide(bool approved) async {
    String? comment;

    if (!approved) {
      comment = await _askComment();
      if (comment == null) return; // cancelled
    }
    if (!mounted) return;

    // Grab everything that needs context BEFORE any await. After the list
    // refreshes this card is removed from the tree, so context is gone.
    final provider = context.read<UserProjectProvider>();
    final messenger = ScaffoldMessenger.of(context);

    final body = <String, dynamic>{
      "taskSubmissionId": widget.item.taskSubmissionId,
      "taskId": widget.item.task.taskId,
      "taskStatus": approved ? "COMPLETED" : "RESUBMITTED",
      "submitStatus": approved ? "APPROVED" : "NOT_APPROVED",
      // omit the key on approve instead of sending null
      if (comment != null) "submitMessage": comment,
    };

    setState(() => _busy = true);

    try {
      final ok = await provider.updateReviewTaskByTeamLeader(body);

      if (ok) {
        // Reload review list; the approved/sent-back card disappears from it

        //remove task from task list
         provider.clearReviewTaskList(
            widget.item.taskSubmissionId, widget.item.task.taskId);
        await widget.onDecided();
      }

      messenger.showSnackBar(SnackBar(
        content: Text(ok
            ? (approved ? 'Task approved' : 'Sent back for revision')
            : 'Action failed. Please try again.'),
      ));
    } catch (e) {
      debugPrint('Review decision failed: $e');
      messenger.showSnackBar(const SnackBar(
        content: Text('Something went wrong. Please try again.'),
      ));
    } finally {
      // the card may already be gone after the refresh
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<String?> _askComment() {
    return showDialog<String>(
      context: context,
      builder: (_) => const _RevisionDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final t = item.task;
    final pColor = _priorityColor(t.taskPriorityStatus);
    final files = item.files;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(t.taskName,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700)),
                ),
                Chip(
                  label: Text(t.taskPriorityStatus,
                      style: TextStyle(fontSize: 10, color: pColor)),
                  backgroundColor: pColor.withValues(alpha: 0.15),
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            if (t.taskDescription.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(t.taskDescription,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: Colors.grey[700])),
            ],
            const Divider(height: 20),
            _info(Icons.person, 'Submitted by', item.submittedBy.name),
            _info(Icons.assignment_ind, 'Assigned to', t.assignedTo.userName),
            _info(Icons.folder, 'Project', t.project.projectName),
            _info(Icons.event, 'Due', t.completionDate),
            _info(Icons.schedule, 'Submitted on',
                _formatDateTime(item.submitDate)),
            if (item.taskSubmitMessage.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(item.taskSubmitMessage,
                    style: const TextStyle(fontSize: 12)),
              ),
            ],
            if (files.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (var i = 0; i < files.length; i++)
                    ActionChip(
                      avatar: Icon(
                          files[i].mimeType.startsWith('image')
                              ? Icons.image
                              : Icons.attach_file,
                          size: 16),
                      label: Text('Attachment ${i + 1}',
                          style: const TextStyle(fontSize: 11)),
                      onPressed: () => _openFile(files[i]),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            _busy
                ? const Center(child: CircularProgressIndicator())
                : Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _decide(false),
                          icon: const Icon(Icons.replay, color: Colors.orange),
                          label: const Text('Revision'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                              backgroundColor: Colors.green),
                          onPressed: () => _decide(true),
                          icon: const Icon(Icons.check),
                          label: const Text('Approve'),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _info(IconData icon, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Icon(icon, size: 14, color: Colors.grey),
            const SizedBox(width: 6),
            Text('$label: ',
                style: const TextStyle(fontSize: 11, color: Colors.grey)),
            Expanded(
              child: Text(value.isEmpty ? '-' : value,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500)),
            ),
          ],
        ),
      );
}

/// Owns its own TextEditingController, so it is disposed only after the
/// dialog's close animation has finished.
class _RevisionDialog extends StatefulWidget {
  const _RevisionDialog();

  @override
  State<_RevisionDialog> createState() => _RevisionDialogState();
}

class _RevisionDialogState extends State<_RevisionDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Request revision'),
      content: TextField(
        controller: _controller,
        maxLines: 4,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'What needs to change?',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isEmpty) return;
            Navigator.pop(context, text);
          },
          child: const Text('Send back'),
        ),
      ],
    );
  }
}
