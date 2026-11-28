import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:truenorthflutterfrontend/app/managerApplication/model/user_create_task_by_leader_model.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/model/team_members_model.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/controller/user_project_provider.dart';

// class CreateTaskByTeamLeader extends StatefulWidget {
//   final Member leaderDetail;
//   final List<Member> teamMember;
//   final projectId;
//   final teamId;
//   const CreateTaskByTeamLeader(
//       {super.key,
//       required this.leaderDetail,
//       required this.teamMember,
//       required this.projectId,
//       required this.teamId});

//   @override
//   State<CreateTaskByTeamLeader> createState() => _CreateTaskByTeamLeaderState();
// }

// class _CreateTaskByTeamLeaderState extends State<CreateTaskByTeamLeader> {
//   final TextEditingController taskNameController = TextEditingController();
//   final TextEditingController taskDescriptionController =
//       TextEditingController();
//   final TextEditingController taskPriorityStatusController =
//       TextEditingController();
//   final TextEditingController taskStatusController = TextEditingController();
//   final TextEditingController allotmentDateController = TextEditingController();
//   final TextEditingController completionDateController =
//       TextEditingController();
//   final TextEditingController createTaskForUserController =
//       TextEditingController();

//   @override
//   void dispose() {
//     taskNameController.dispose();
//     taskDescriptionController.dispose();
//     taskPriorityStatusController.dispose();
//     taskStatusController.dispose();
//     allotmentDateController.dispose();
//     completionDateController.dispose();
//     super.dispose();
//   }

//   Widget buildTextField(String label, TextEditingController controller) {
//     return TextField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//         contentPadding:
//             const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//         body: GestureDetector(
//       onTap: () {
//         print("hello");
//         FocusScope.of(context).unfocus();
//       },
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Center(
//           child: Column(
//             children: [
//               SizedBox(height: MediaQuery.of(context).size.height * 2 / 100),
//               Text(
//                 'Create Task',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blueAccent,
//                   letterSpacing: 1.2,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: MediaQuery.of(context).size.height * 2 / 100),
//               buildTextField('Task Name', taskNameController),
//               const SizedBox(height: 16),
//               buildTextField('Task Description', taskDescriptionController),
//               const SizedBox(height: 16),
//               TextField(
//                 controller: taskPriorityStatusController,
//                 readOnly: true,
//                 decoration: InputDecoration(
//                   labelText: "Priority Status",
//                   suffixIcon: PopupMenuButton<String>(
//                     icon: Icon(Icons.arrow_drop_down),
//                     onSelected: (value) {
//                       taskPriorityStatusController.text = value;
//                     },
//                     itemBuilder: (BuildContext context) {
//                       return priorityStatus
//                           .map<PopupMenuItem<String>>((String value) {
//                         return new PopupMenuItem(
//                             child: new Text(value), value: value);
//                       }).toList();
//                     },
//                   ),
//                   labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   contentPadding:
//                       const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextField(
//                 readOnly: true,
//                 controller: allotmentDateController,
//                 decoration: InputDecoration(
//                   labelText: "Allotment Date (YYYY-MM-DD)",
//                   labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//                   suffixIcon: IconButton(
//                       onPressed: () {
//                         selectDateAlloted(context);
//                       },
//                       icon: Icon(Icons.calendar_month)),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   contentPadding:
//                       const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextField(
//                 readOnly: true,
//                 controller: completionDateController,
//                 decoration: InputDecoration(
//                   labelText: "Completion Date (YYYY-MM-DD)",
//                   labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//                   suffixIcon: IconButton(
//                       onPressed: () {
//                         selectDateCompletion(context);
//                       },
//                       icon: Icon(Icons.calendar_month)),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   contentPadding:
//                       const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextField(
//                 controller: createTaskForUserController,
//                 readOnly: true, // prevent manual typing (optional)
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   labelText: "Task Assigned",
//                   labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//                   suffixIcon: PopupMenuButton<Member>(
//                     icon: const Icon(Icons.arrow_drop_down),
//                     onSelected: (Member member) {
//                       setState(() {
//                         selectedMemberToAssignedTask = member.userId;
//                         createTaskForUserController.text = member.memberName;
//                       });
//                     },
//                     itemBuilder: (BuildContext context) {
//                       return widget.teamMember.map((member) {
//                         return PopupMenuItem<Member>(
//                           value: member,
//                           child: Text(member.memberName),
//                         );
//                       }).toList();
//                     },
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Consumer<UserProjectProvider>(
//                 builder: (context, provider, child) {
//                   return provider.isCreateTask
//                       ? Center(child: CircularProgressIndicator())
//                       : SizedBox(
//                           width: double.infinity,
//                           child: ElevatedButton(
//                             onPressed: () async {
//                               // print("Task Name: ${taskNameController.text}");
//                               // print(
//                               //     "Description: ${taskDescriptionController.text}");
//                               // print(
//                               //     "Priority: ${taskPriorityStatusController.text}");
//                               // print(
//                               //     "Allotment: ${allotmentDateController.text}");
//                               // print(
//                               //     "Completion: ${completionDateController.text}");
//                               if (taskNameController.text.isEmpty) {
//                                 ShowTaostMessage.toastMessage(
//                                     context, "Enter Task Name");
//                                 return;
//                               } else if (taskDescriptionController
//                                   .text.isEmpty) {
//                                 ShowTaostMessage.toastMessage(
//                                     context, "Enter Task  Description");
//                                 return;
//                               } else if (taskPriorityStatusController
//                                   .text.isEmpty) {
//                                 ShowTaostMessage.toastMessage(
//                                     context, "Select Priority Status");
//                                 return;
//                               } else if (allotmentDateController.text.isEmpty) {
//                                 ShowTaostMessage.toastMessage(
//                                     context, "Select Task Allotment Date");
//                                 return;
//                               } else if (completionDateController
//                                   .text.isEmpty) {
//                                 ShowTaostMessage.toastMessage(
//                                     context, "Select Task completion Date");
//                                 return;
//                               } else if (createTaskForUserController
//                                   .text.isEmpty) {
//                                 ShowTaostMessage.toastMessage(
//                                     context, "Select  Assign User For Task");
//                                 return;
//                               }

//                               final crt = CreateTaskByLeaderModel(
//                                 taskName: taskNameController.text.trim(),
//                                 taskDescription:
//                                     taskDescriptionController.text.trim(),
//                                 taskPriorityStatus:
//                                     taskPriorityStatusController.text.trim(),
//                                 taskAssignedToUser:
//                                     selectedMemberToAssignedTask ?? 0,
//                                 taskCreatedById: widget.leaderDetail.userId,
//                                 allotmentDate: allotmentDateController.text,
//                                 completionDate: completionDateController.text,
//                                 tnecProjectId: widget.projectId,
//                                 tnecPtTeamId: widget.teamId,
//                               );
//                               // Navigator.pushReplacement(
//                               //     context,
//                               //     MaterialPageRoute(
//                               //         builder: (context) => UserHomePage()));
//                               await provider
//                                   .createTaskByTeamLeader(crt.toJson());
//                               //.then((_) {

//                               if (provider.error == null) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(
//                                       content:
//                                           Text('Task created successfully')),
//                                 );
//                                 // Navigator.push(
//                                 //     context,
//                                 //     MaterialPageRoute(
//                                 //         builder: (context) =>
//                                 //             ListOfUiScreen()));
//                                   Navigator.pop(context);
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                       content:
//                                           Text('Error: ${provider.error}')),
//                                 );
//                               }
//                             },

//                             // );

//                             child: const Padding(
//                               padding: EdgeInsets.symmetric(vertical: 14),
//                               child: Text(
//                                 'Create Task',
//                                 style: TextStyle(fontSize: 16),
//                               ),
//                             ),
//                           ),
//                         );
//                 },
//               )
//             ],
//           ),
//         ),
//       ),
//     ));
//   }

//   List<String> priorityStatus = ["High"];
//   DateTime? _selectedDate;

//   Future<void> selectDateAlloted(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: _selectedDate ?? DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//     if (picked != null && picked != _selectedDate) {
//       setState(() {
//         _selectedDate = picked;
//         allotmentDateController.text =
//             _selectedDate.toString().substring(0, 10).trim();
//       });
//     }
//   }

//   DateTime? _selectedDate2;
//   Future<void> selectDateCompletion(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: _selectedDate ?? DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//     if (picked != null && picked != _selectedDate) {
//       setState(() {
//         _selectedDate2 = picked;
//         completionDateController.text =
//             _selectedDate2.toString().substring(0, 10).trim();
//       });
//     }
//   }

//   int? selectedMemberToAssignedTask;
//   //Member? selectedMemberToAssignedTask;
//   int? userUid;
//   Future<void> getUserBySharedPreferenceId() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     final userId = prefs.getInt('uuid');
//     userUid = userId;
//   }
// }
class CreateTaskByTeamLeader extends StatefulWidget {
  final Member leaderDetail;
  final List<Member> teamMember;
  final dynamic projectId;
  final dynamic teamId;

  const CreateTaskByTeamLeader({
    super.key,
    required this.leaderDetail,
    required this.teamMember,
    required this.projectId,
    required this.teamId,
  });

  @override
  State<CreateTaskByTeamLeader> createState() => _CreateTaskByTeamLeaderState();
}

class _CreateTaskByTeamLeaderState extends State<CreateTaskByTeamLeader> {
  final _formKey = GlobalKey<FormState>();

  final _taskNameController = TextEditingController();
  final _taskDescriptionController = TextEditingController();
  final _allotmentDateController = TextEditingController();
  final _completionDateController = TextEditingController();
  final _assigneeController = TextEditingController();

  // Add / remove priorities here (make sure your backend accepts them).
  static const List<_Priority> _priorities = [
    _Priority('High', Colors.red, Icons.keyboard_double_arrow_up_rounded),
    _Priority('Medium', Colors.orange, Icons.drag_handle_rounded),
    _Priority('Low', Colors.green, Icons.keyboard_double_arrow_down_rounded),
  ];

  String? _selectedPriority;
  DateTime? _allotmentDate;
  DateTime? _completionDate;
  int? _selectedMemberId;
  bool _showPriorityError = false;

  @override
  void dispose() {
    _taskNameController.dispose();
    _taskDescriptionController.dispose();
    _allotmentDateController.dispose();
    _completionDateController.dispose();
    _assigneeController.dispose();
    super.dispose();
  }

  // ---------- helpers ----------

  String _formatDate(DateTime d) => d.toString().substring(0, 10);

  InputDecoration _decoration(
    String label, {
    IconData? icon,
    Widget? suffix,
    String? hint,
  }) {
    final scheme = Theme.of(context).colorScheme;
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: c, width: w),
        );

    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: icon == null ? null : Icon(icon, size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: scheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: border(Colors.grey.shade300),
      focusedBorder: border(scheme.primary, 1.6),
      errorBorder: border(scheme.error),
      focusedErrorBorder: border(scheme.error, 1.6),
    );
  }

  Future<void> _pickAllotmentDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _allotmentDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      helpText: 'Select allotment date',
    );
    if (picked == null) return;
    setState(() {
      _allotmentDate = picked;
      _allotmentDateController.text = _formatDate(picked);
      // completion cannot be before allotment
      if (_completionDate != null && _completionDate!.isBefore(picked)) {
        _completionDate = null;
        _completionDateController.clear();
      }
    });
  }

  Future<void> _pickCompletionDate() async {
    final start = _allotmentDate ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _completionDate ?? start,
      firstDate: start,
      lastDate: DateTime(2101),
      helpText: 'Select completion date',
    );
    if (picked == null) return;
    setState(() {
      _completionDate = picked;
      _completionDateController.text = _formatDate(picked);
    });
  }

  Future<void> _pickAssignee() async {
    FocusScope.of(context).unfocus();
    final member = await showModalBottomSheet<Member>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.6,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(
                    'Assign task to',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: widget.teamMember.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final m = widget.teamMember[i];
                      final selected = m.userId == _selectedMemberId;
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(_initial(m.memberName)),
                        ),
                        title: Text(m.memberName),
                        trailing: selected
                            ? Icon(Icons.check_circle,
                                color: Theme.of(ctx).colorScheme.primary)
                            : null,
                        onTap: () => Navigator.pop(ctx, m),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (member != null) {
      setState(() {
        _selectedMemberId = member.userId;
        _assigneeController.text = member.memberName;
      });
    }
  }

  String _initial(String name) =>
      name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();

  Future<void> _submit(UserProjectProvider provider) async {
    final formOk = _formKey.currentState!.validate();
    final priorityOk = _selectedPriority != null;
    setState(() => _showPriorityError = !priorityOk);
    if (!formOk || !priorityOk) return;

    final task = CreateTaskByLeaderModel(
      taskName: _taskNameController.text.trim(),
      taskDescription: _taskDescriptionController.text.trim(),
      taskPriorityStatus: _selectedPriority!,
      taskAssignedToUser: _selectedMemberId ?? 0,
      taskCreatedById: widget.leaderDetail.userId,
      allotmentDate: _allotmentDateController.text,
      completionDate: _completionDateController.text,
      tnecProjectId: widget.projectId,
      tnecPtTeamId: widget.teamId,
    );

    await provider.createTaskByTeamLeader(task.toJson());

    if (!mounted) return;
    if (provider.error == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task created successfully'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${provider.error}'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  String? _required(String? v, String message) =>
      (v == null || v.trim().isEmpty) ? message : null;

  // ---------- UI ----------

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Create Task'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              _headerCard(scheme),
              const SizedBox(height: 16),
              _section(
                title: 'Task details',
                icon: Icons.edit_note_rounded,
                children: [
                  TextFormField(
                    controller: _taskNameController,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: _decoration('Task name',
                        icon: Icons.title_rounded, hint: 'e.g. Create  Map'),
                    validator: (v) => _required(v, 'Enter task name'),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _taskDescriptionController,
                    minLines: 3,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: _decoration('Description',
                            icon: Icons.notes_rounded,
                            hint: 'What needs to be done?')
                        .copyWith(alignLabelWithHint: true),
                    validator: (v) => _required(v, 'Enter task description'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _section(
                title: 'Priority',
                icon: Icons.flag_rounded,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: _priorities.map(_priorityChip).toList(),
                  ),
                  if (_showPriorityError)
                    Padding(
                      padding: const EdgeInsets.only(top: 8, left: 4),
                      child: Text(
                        'Select priority status',
                        style: TextStyle(color: scheme.error, fontSize: 12),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              _section(
                title: 'Schedule',
                icon: Icons.event_rounded,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _allotmentDateController,
                          readOnly: true,
                          onTap: _pickAllotmentDate,
                          decoration: _decoration('Start date',
                              icon: Icons.calendar_month_rounded,
                              hint: 'YYYY-MM-DD'),
                          validator: (v) => _required(v, 'Select start date'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _completionDateController,
                          readOnly: true,
                          onTap: _pickCompletionDate,
                          decoration: _decoration('Due date',
                              icon: Icons.event_available_rounded,
                              hint: 'YYYY-MM-DD'),
                          validator: (v) => _required(v, 'Select due date'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _section(
                title: 'Assignee',
                icon: Icons.person_rounded,
                children: [
                  TextFormField(
                    controller: _assigneeController,
                    readOnly: true,
                    onTap: _pickAssignee,
                    decoration: _decoration(
                      'Assign to',
                      icon: Icons.person_outline_rounded,
                      suffix: const Icon(Icons.arrow_drop_down_rounded),
                    ),
                    validator: (v) => _required(v, 'Select user for task'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Consumer<UserProjectProvider>(
                builder: (context, provider, _) {
                  return SizedBox(
                    height: 52,
                    child: FilledButton.icon(
                      onPressed: provider.isCreateTask
                          ? null
                          : () => _submit(provider),
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: provider.isCreateTask
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.4,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.add_task_rounded),
                      label: Text(
                        provider.isCreateTask ? 'Creating...' : 'Create Task',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerCard(ColorScheme scheme) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [scheme.primary, scheme.primary.withValues(alpha: 0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            child: const Icon(Icons.assignment_rounded, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'New task',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Created by ${widget.leaderDetail.memberName}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon,
                  size: 20, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }

  Widget _priorityChip(_Priority p) {
    final selected = _selectedPriority == p.label;
    return ChoiceChip(
      showCheckmark: false,
      selected: selected,
      onSelected: (_) => setState(() {
        _selectedPriority = p.label;
        _showPriorityError = false;
      }),
      avatar: Icon(p.icon, size: 18, color: selected ? Colors.white : p.color),
      label: Text(p.label),
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black87,
        fontWeight: FontWeight.w600,
      ),
      selectedColor: p.color,
      backgroundColor: p.color.withValues(alpha: 0.1),
      side: BorderSide(color: p.color.withValues(alpha: 0.4)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
    );
  }
}

class _Priority {
  final String label;
  final Color color;
  final IconData icon;
  const _Priority(this.label, this.color, this.icon);
}
