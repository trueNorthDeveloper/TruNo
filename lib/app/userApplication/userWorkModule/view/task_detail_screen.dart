import 'dart:io';

import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/model/project_team_task.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/model/user_task_submit_model.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/model/team_members_model.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userHomePageModule/controller/user_dashboard_provider.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/controller/user_project_provider.dart';
import 'package:truenorthflutterfrontend/app/unUsedButImp/user_list_of_screen.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/mesage_snack_bar.dart';

// class TaskDetailScreen extends StatefulWidget {
//  // final Task task;
//  final AllTask task;

//   final List<Member> members;

//   TaskDetailScreen(
//       {super.key, required this.task, required List<Member> this.members});

//   @override
//   State<TaskDetailScreen> createState() => _MyWidgetState();
// }

// class _MyWidgetState extends State<TaskDetailScreen> {
//   Member? selectedMemberToSubmit;

//   TextEditingController message = TextEditingController();
//   TextEditingController submittedTaskController = TextEditingController();
//   TextEditingController submitUserId = TextEditingController();
//   Future<String?> showDialogBoxForImage(BuildContext context) async {
//     return showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Select Source'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               leading: Icon(Icons.image, color: Colors.deepPurple),
//               title: Text('Image from Gallery'),
//               onTap: () {
//                 Navigator.of(context).pop('image'); // return "image" action
//               },
//             ),
//             Divider(),
//             ListTile(
//               leading: Icon(Icons.insert_drive_file, color: Colors.teal),
//               title: Text('Pick File (PDF, DOC, etc.)'),
//               onTap: () {
//                 Navigator.of(context).pop('file'); // return "file" action
//               },
//             ),
//           ],
//         ),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       ),
//     );
//   }

//   Widget buildFileCard(String file) {
//     final fileName = file.split('/').last;
//     final extension = fileName.split('.').last.toLowerCase();

//     IconData icon;
//     if (extension == 'pdf') {
//       icon = Icons.picture_as_pdf;
//     } else if (['doc', 'docx'].contains(extension)) {
//       icon = Icons.description;
//     } else if (['jpg', 'jpeg', 'png'].contains(extension)) {
//       icon = Icons.image;
//     } else {
//       icon = Icons.insert_drive_file;
//     }

//     return Container(
//       padding: EdgeInsets.all(12),
//       margin: EdgeInsets.symmetric(vertical: 10),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: Colors.grey),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, size: 40, color: Colors.indigo),
//           SizedBox(width: 15),
//           Expanded(
//             child: Text(fileName, style: TextStyle(fontSize: 16)),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//         canPop: !context.watch<UserProjectProvider>().isSubmitTask,
//         // ignore: deprecated_member_use
//         onPopInvoked: (didPop) => {
//               if (!didPop)
//                 {
//                   ShowTaostMessage.toastMessage(
//                     context,
//                     "Please wait for the request to be finished.",
//                   ),
//                 }
//             },
//         child: Scaffold(
//             appBar: AppBar(
//               title: Text("Submit and Details"),
//             ),
//             backgroundColor: Colors.white,
//             body: GestureDetector(
//               onTap: () {
//                 FocusScope.of(context).unfocus();
//               },
//               child: SingleChildScrollView(
//                 child: Center(
//                   child: Column(
//                     children: [
//                       SizedBox(
//                         height: SizeConFig.screenHeight * 2 / 100,
//                       ),
//                       SafeArea(
//                         child: Column(
//                           children: [
//                             SizedBox(
//                               //height: SizeConFig.screenHeight * 25 / 100,
//                               width: SizeConFig.screenWidth * 95 / 100,
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 3 / 100),
//                                   Center(
//                                     child: Text(
//                                       widget.task.taskName!,
//                                       style: TextStyle(
//                                         fontSize: 20,
//                                         fontWeight: FontWeight.w600,
//                                         fontStyle: FontStyle.normal,
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 3 / 100),
//                                   Center(
//                                     child: SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 15 / 100,
//                                       width: SizeConFig.screenWidth * 80 / 100,
//                                       //  color: Colors.green,
//                                       child: Column(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceAround,
//                                         children: [
//                                           costomTextbox(
//                                               "Status", widget.task.taskStatus!),
//                                           SizedBox(
//                                             height: SizeConFig.screenHeight *
//                                                 0.5 /
//                                                 100,
//                                           ),
//                                           costomTextbox("Assigned to ",
//                                               widget.task.assignedTo!.userName),
//                                           SizedBox(
//                                             height: SizeConFig.screenHeight *
//                                                 0.5 /
//                                                 100,
//                                           ),
//                                           costomTextbox("Allotment",
//                                               widget.task.allotmentDate!),
//                                           SizedBox(
//                                             height: SizeConFig.screenHeight *
//                                                 0.5 /
//                                                 100,
//                                           ),
//                                           costomTextbox("Due Date",
//                                               widget.task.completionDate!),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 3 / 100),
//                                   Stack(children: [
//                                     Positioned(
//                                       child: Container(
//                                         height:
//                                             SizeConFig.screenHeight * 8 / 100,
//                                         decoration: BoxDecoration(
//                                           color: const Color.fromARGB(
//                                             255,
//                                             244,
//                                             243,
//                                             243,
//                                           ),
//                                         ),
//                                         child: TextField(
//                                           controller: message,
//                                           decoration: InputDecoration(
//                                             hintText: "Task...Message",
//                                             hintStyle: TextStyle(
//                                               color: Colors.blueGrey,
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.w500,
//                                             ),
//                                             border: OutlineInputBorder(
//                                               //  borderSide: BorderSide.none,
//                                               borderSide: BorderSide(
//                                                   color: const Color.fromARGB(
//                                                       255, 191, 195, 189)),
//                                               borderRadius: BorderRadius.all(
//                                                 Radius.circular(10),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ]),
//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 1 / 100),
//                                   //select Multiple image from gallery.........
//                                   Consumer<UserDashboardProvider>(
//                                     builder: (context, provider, child) {
//                                       if (provider.listofImage.isNotEmpty) {
//                                         final images = provider.listofImage;
//                                         return Column(
//                                           children: [
//                                             Padding(
//                                                 padding:
//                                                     const EdgeInsets.all(8.0),
//                                                 child: GridView.builder(
//                                                   shrinkWrap: true,
//                                                   physics:
//                                                       const NeverScrollableScrollPhysics(),
//                                                   gridDelegate:
//                                                       const SliverGridDelegateWithFixedCrossAxisCount(
//                                                     crossAxisCount: 3,
//                                                     crossAxisSpacing: 8,
//                                                     mainAxisSpacing: 8,
//                                                   ),
//                                                   itemCount: images.length + 1,
//                                                   itemBuilder:
//                                                       (context, index) {
//                                                     if (index ==
//                                                         images.length) {
//                                                       // Add More Button
//                                                       return GestureDetector(
//                                                         onTap: () {
//                                                           // provider.pickMoreImages(); // define this in provider
//                                                           provider
//                                                               .selectMutliImageFromGallery();
//                                                         },
//                                                         child: Container(
//                                                           color:
//                                                               Colors.grey[300],
//                                                           child: const Icon(
//                                                               Icons.add,
//                                                               size: 40),
//                                                         ),
//                                                       );
//                                                     }
//                                                     final img = images[index];
//                                                     return Stack(
//                                                       children: [
//                                                         ClipRRect(
//                                                           borderRadius:
//                                                               BorderRadius
//                                                                   .circular(8),
//                                                           child: Image.file(
//                                                             File(img),
//                                                             fit: BoxFit.cover,
//                                                             width:
//                                                                 double.infinity,
//                                                             height:
//                                                                 double.infinity,
//                                                           ),
//                                                         ),
//                                                         Positioned(
//                                                             right: 0,
//                                                             top: 0,
//                                                             child:
//                                                                 GestureDetector(
//                                                                     onTap: () {
//                                                                       // provider.removeImage(index);
//                                                                       context
//                                                                           .read<
//                                                                               UserDashboardProvider>()
//                                                                           .clearImageFromList(
//                                                                               index);
//                                                                     },
//                                                                     child:
//                                                                         Container(
//                                                                       decoration:
//                                                                           const BoxDecoration(
//                                                                         color: Colors
//                                                                             .black54,
//                                                                         shape: BoxShape
//                                                                             .circle,
//                                                                       ),
//                                                                       child:
//                                                                           const Icon(
//                                                                         Icons
//                                                                             .close,
//                                                                         color: Colors
//                                                                             .white,
//                                                                         size:
//                                                                             20,
//                                                                       ),
//                                                                     )))
//                                                       ],
//                                                     );
//                                                   },
//                                                 ))
//                                           ],
//                                         );
//                                       } else {
//                                         return const SizedBox();
//                                       }
//                                     },
//                                   ),
//                                   //selcect multiple file from gallery.

//                                   Consumer<UserDashboardProvider>(
//                                     builder: (context, prov, child) {
//                                       if (prov.listOfFiles.isNotEmpty) {
//                                         final files = prov.listOfFiles;
//                                         return Column(
//                                           children: [
//                                             Padding(
//                                                 padding:
//                                                     const EdgeInsets.all(8.0),
//                                                 child: ListView.builder(
//                                                   shrinkWrap: true,
//                                                   physics:
//                                                       const NeverScrollableScrollPhysics(),
//                                                   itemCount: files.length + 1,
//                                                   itemBuilder:
//                                                       (context, index) {
//                                                     // final filess = files[index];

//                                                     if (index == files.length) {
//                                                       return ListTile(
//                                                         leading: CircleAvatar(
//                                                           backgroundColor:
//                                                               Colors.blue
//                                                                   .shade100,
//                                                           child: const Icon(
//                                                               Icons.add,
//                                                               color:
//                                                                   Colors.blue),
//                                                         ),
//                                                         title: const Text(
//                                                           "Add more files",
//                                                           style: TextStyle(
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w500),
//                                                         ),
//                                                         onTap: () {
//                                                           prov.selectListOfFile();
//                                                         },
//                                                       );
//                                                     }
//                                                     final file = files[index];
//                                                     return ListTile(
//                                                       title:
//                                                           buildFileCard(file),
//                                                       trailing: IconButton(
//                                                           onPressed: () {
//                                                             prov.clearListFiles(
//                                                                 index);
//                                                           },
//                                                           icon: Icon(
//                                                               Icons.cancel)),
//                                                     );
//                                                   },
//                                                 ))
//                                           ],
//                                         );
//                                       } else {
//                                         return SizedBox();
//                                       }
//                                     },
//                                   ),

//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 3 / 100),
//                                   Consumer<UserDashboardProvider>(
//                                     builder: (context, pro, child) {
//                                       if (pro.isImage == false &&
//                                           pro.isFile == false) {
//                                         return Center(
//                                           child: AppButton(
//                                             text: 'Upload File',
//                                             onPressed: () async {
//                                               FocusScope.of(context).unfocus();
//                                               final result =
//                                                   await showDialogBoxForImage(
//                                                       context);

//                                               if (result == 'image') {
//                                                 pro.selectMutliImageFromGallery();
//                                               } else if (result == 'file') {
//                                                 pro.selectListOfFile();
//                                               }
//                                             },
//                                             buttonColor: Colors.blue,
//                                             borderRadius: 80,
//                                             elevation: 4,
//                                             padding: 12,
//                                             fontSize: 12,
//                                             textColor: Colors.white,
//                                             fontWeight: FontWeight.bold,
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 0.3,
//                                             height: 40,
//                                             borderWidth: 0,
//                                           ),
//                                         );
//                                       } else {
//                                         return SizedBox();
//                                       }
//                                     },
//                                   ),
//                                   //SELECT MEMEBER WHO HAVE TO SUBMIT TASK.................
//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 3 / 100),
//                                   //  ElevatedButton(onPressed: () {
//                                   //    print(widget.members.map((item)=>item.memberName));
//                                   //  }, child: Text("getteam")),

// //HERE WE WILL USE DROPDOWN BUTTON.........
//                                   // TextField(
//                                   //     readOnly: true,
//                                   //     controller: submittedTaskController,
//                                   //     decoration: InputDecoration(
//                                   //         border: OutlineInputBorder(),
//                                   //         labelText: "Submitted To",
//                                   //         suffixIcon: PopupMenuButton<String>(
//                                   //           icon: const Icon(Icons.arrow_drop_down),
//                                   //           onSelected: (Member member) {
//                                   //             setState(() {
//                                   //               submitUserId=member.userId;
//                                   //                submittedTaskController.text = member.memberName;
//                                   //             });

//                                   //           },
//                                   //           itemBuilder: (BuildContext context) {
//                                   //             return widget.members
//                                   //                 .map((Member member){})

//                                   //           },
//                                   //         ))),
//                                   TextField(
//                                     controller: submittedTaskController,
//                                     readOnly:
//                                         true, // prevent manual typing (optional)
//                                     decoration: InputDecoration(
//                                       border: OutlineInputBorder(),
//                                       labelText: "Submitted To",
//                                       suffixIcon: PopupMenuButton<Member>(
//                                         icon: const Icon(Icons.arrow_drop_down),
//                                         onSelected: (Member member) {
//                                           setState(() {
//                                             selectedMemberToSubmit = member;
//                                             submittedTaskController.text =
//                                                 member.memberName;
//                                           });
//                                         },
//                                         itemBuilder: (BuildContext context) {
//                                           return widget.members
//                                               .map((Member member) {
//                                             return PopupMenuItem<Member>(
//                                               value: member,
//                                               child: Text(member.memberName),
//                                             );
//                                           }).toList();
//                                         },
//                                       ),
//                                     ),
//                                   ),

//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 3 / 100),

//                                   Consumer<UserProjectProvider>(
//                                     builder: (context, provider, child) {
//                                       if (provider.isSubmitTask ||
//                                           provider.isSubmitFile) {
//                                         return const Center(
//                                             child: CircularProgressIndicator());
//                                       }

//                                       return Center(
//                                         child: AppButton(
//                                           text: "Submit Task",
//                                           onPressed: () async {
//                                             FocusScope.of(context).unfocus();

//                                             // final prefs = await SharedPreferences
//                                             //     .getInstance();
//                                             // final uuid = prefs.getInt("uuid");

//                                             // // Basic validation
//                                             // if (uuid == null) {
//                                             //   ShowTaostMessage.toastMessage(
//                                             //       context, "User not found");
//                                             //   return;
//                                             // }

//                                             if (message.text.trim().isEmpty) {
//                                               ShowTaostMessage.toastMessage(
//                                                   context,
//                                                   "Enter task message");
//                                               return;
//                                             }

//                                             // Prepare data
//                                             // final int taskId = widget.task.taskId;
//                                             // final int taskSubmitById = uuid;
//                                             // final int taskSubmitToId =
//                                             //     1; //
//                                             // final String parent = "projects";
//                                             // final String child =
//                                             //     widget.task.project.projectName;
//                                             // final String team =
//                                             //     widget.task.team.teamName;
//                                             // final String userEid =
//                                             //     widget.task.assignedTo.userEid;

//                                             // Create task object
//                                             final TaskSubmit taskSubmit =
//                                                 TaskSubmit(
//                                                     message:
//                                                         message.text.trim(),
//                                                     taskId: widget.task.taskId!,
//                                                     // submittedById: uuid,
//                                                     submittedToId:
//                                                         selectedMemberToSubmit!
//                                                             .userId,
//                                                     parent: "projects",
//                                                     child: widget.task.project!
//                                                         .projectName,
//                                                     team: widget
//                                                         .task.team!.teamName,
//                                                     userEid: widget.task
//                                                         .assignedTo!.userEid);

//                                             final projectProvider = context
//                                                 .read<UserProjectProvider>();
//                                             final userDashBoard = context
//                                                 .read<UserDashboardProvider>();

//                                             // Collect all files (docs + images)
//                                             List<String> files = [
//                                               ...userDashBoard.listOfFiles,
//                                               ...userDashBoard.listofImage,
//                                             ];
//                                             //print(taskSubmit.toJson());
//                                             // 🔹 Await submission
//                                             await projectProvider
//                                                 .submitTaskWithOrWithOutFileProvider(
//                                               taskSubmit.toJson(),
//                                               files,
//                                             );

//                                             // Check result
//                                             if (projectProvider.error != null) {
//                                               ShowTaostMessage.toastMessage(
//                                                 context,
//                                                 "Task submitted, but file upload failed.",
//                                               );
//                                               return;
//                                             }

//                                             // Success
//                                             ShowTaostMessage.toastMessage(
//                                                 context,
//                                                 "Task submitted successfully!");

//                                             // Clear input
//                                             message.clear();
//                                             userDashBoard.listOfFiles.clear();
//                                             userDashBoard.listofImage.clear();
//                                             // create a method in provider to clear both lists

//                                             // Navigate back to Home
//                                             Navigator.pushReplacement(
//                                               context,
//                                               MaterialPageRoute(
//                                                 builder: (context) =>
//                                                     ListOfUiScreen(),
//                                               ),
//                                             );
//                                           },
//                                           buttonColor: Colors.blue,
//                                           borderRadius: 80,
//                                           elevation: 4,
//                                           padding: 12,
//                                           fontSize: 12,
//                                           textColor: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               0.8,
//                                           height: 40,
//                                           borderWidth: 0,
//                                         ),
//                                       );
//                                     },
//                                   ),

//                                   SizedBox(
//                                       height:
//                                           SizeConFig.screenHeight * 3 / 100),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             )));
//   }

//   Widget costomTextbox(String textName, String textItem) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       // crossAxisAlignment:CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             SizedBox(
//               // width: SizeConFig.screenWidth * 22 / 100,
//               child: Text(
//                 textName,
//                 style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
//               ),
//             ),
//             SizedBox(
//               width: SizeConFig.screenWidth * 35 / 100,
//               child: Text(
//                 textItem,
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 15,
//                   color: Colors.blueGrey,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget customButtomD(String name, int i) {
//     final upDateCommAndDes = Provider.of<UserDashboardProvider>(context);
//     bool isSelected = upDateCommAndDes.intchangeColorInTaskDetail == i;

//     return SizedBox(
//       width: SizeConFig.screenWidth * 25 / 100,
//       //color:
//       //  Colors.pink,
//       child: GestureDetector(
//         onTap: () {
//           upDateCommAndDes.changeColorInTaskDetail(i);
//         },
//         child: Text(
//           name,
//           style: TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w500,
//             color: isSelected ? Colors.green : Colors.black,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget customLineD(int i) {
//     final upDateCommAndDes2 = Provider.of<UserDashboardProvider>(context);
//     bool isSelected2 = upDateCommAndDes2.intchangeColorInTaskDetail == i;
//     return Container(
//       height: SizeConFig.screenHeight * 0.5 / 100,
//       width: SizeConFig.screenWidth * 25 / 100,
//       decoration: BoxDecoration(
//         color: isSelected2 ? Colors.green : Colors.white,
//       ),
//     );
//   }
// }

// keep your existing imports: UserProjectProvider, UserDashboardProvider,
// AllTask, Member, TaskSubmit, ShowTaostMessage, ListOfUiScreen

class TaskDetailScreen extends StatefulWidget {
  final AllTask task;
  final List<Member> members;

  const TaskDetailScreen({
    super.key,
    required this.task,
    required this.members,
  });

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  final TextEditingController message = TextEditingController();
  Member? selectedMemberToSubmit;

  @override
  void dispose() {
    message.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------------
  // HELPERS
  // ------------------------------------------------------------------
  String _val(String? v) => (v == null || v.trim().isEmpty) ? '-' : v.trim();

  Color _statusColor(String? s) {
    final v = (s ?? '').toLowerCase();
    if (v.contains('complete') || v.contains('done') || v.contains('approve')) {
      return Colors.green;
    }
    if (v.contains('progress')) return Colors.blue;
    if (v.contains('review') || v.contains('submit')) return Colors.purple;
    if (v.contains('reject') || v.contains('overdue')) return Colors.red;
    if (v.contains('pending')) return Colors.orange;
    return Colors.blueGrey;
  }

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

  Future<String?> _pickSourceSheet() {
    return showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.image, color: Colors.deepPurple),
              title: const Text('Images from gallery'),
              onTap: () => Navigator.pop(context, 'image'),
            ),
            ListTile(
              leading: const Icon(Icons.insert_drive_file, color: Colors.teal),
              title: const Text('Files (PDF, DOC, etc.)'),
              onTap: () => Navigator.pop(context, 'file'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------------
  // SUBMIT
  // ------------------------------------------------------------------
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    if (message.text.trim().isEmpty) {
      ShowTaostMessage.toastMessage(context, "Enter task message");
      return;
    }
    if (selectedMemberToSubmit == null) {
      ShowTaostMessage.toastMessage(
          context, "Select who to submit the task to");
      return;
    }

    final task = widget.task;
    final taskSubmit = TaskSubmit(
      message: message.text.trim(),
      taskId: task.taskId!,
      submittedToId: selectedMemberToSubmit!.userId,
      parent: "projects",
      child: task.project!.projectName,
      team: task.team!.teamName,
      userEid: task.assignedTo!.userEid,
    );

    final projectProvider = context.read<UserProjectProvider>();
    final dash = context.read<UserDashboardProvider>();

    final files = [...dash.listOfFiles, ...dash.listofImage];

    await projectProvider.submitTaskWithOrWithOutFileProvider(
      taskSubmit.toJson(),
      files,
    );

    if (!mounted) return; // context is unsafe after an await

    if (projectProvider.error != null) {
      ShowTaostMessage.toastMessage(
          context, "Task submitted, but file upload failed.");
      return;
    }

    ShowTaostMessage.toastMessage(context, "Task submitted successfully!");
    message.clear();
    dash.clearAttachments(); // see provider note below

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ListOfUiScreen()),
    );
  }

  // ------------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final isBusy = context.watch<UserProjectProvider>().isSubmitTask;
    final task = widget.task;

    return PopScope(
      canPop: !isBusy,
      // ignore: deprecated_member_use
      onPopInvoked: (didPop) {
        if (!didPop) {
          ShowTaostMessage.toastMessage(
              context, "Please wait for the request to be finished.");
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        appBar: AppBar(
          title: const Text("Task Details"),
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
              _descriptionCard(task),
              const SizedBox(height: 12),
              _detailsCard(task),
              const SizedBox(height: 12),
              _submitCard(),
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
            Row(
              children: [
                if (icon != null) Icon(icon, size: 18, color: Colors.indigo),
                if (icon != null) const SizedBox(width: 8),
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700)),
              ],
            ),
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
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, size: 14, color: color),
          if (icon != null) const SizedBox(width: 4),
          Text(label,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }

  Widget _headerCard(AllTask task) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _val(task.taskName),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _chip(_val(task.taskStatus), _statusColor(task.taskStatus),
                  icon: Icons.flag_outlined),
              _chip("Priority: ${_val(task.taskPriorityStatus)}",
                  _priorityColor(task.taskPriorityStatus),
                  icon: Icons.priority_high),
            ],
          ),
        ],
      ),
    );
  }

  Widget _descriptionCard(AllTask task) {
    return _card(
      title: "Description",
      icon: Icons.notes,
      child: Text(
        _val(task.taskDescription),
        style:
            TextStyle(fontSize: 14, height: 1.4, color: Colors.grey.shade800),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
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
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _detailsCard(AllTask task) {
    final submitted = (task.submitDate ?? '').trim();
    return _card(
      title: "Task Information",
      icon: Icons.info_outline,
      child: Column(
        children: [
          _detailRow(Icons.folder_outlined, "Project",
              _val(task.project?.projectName)),
          _detailRow(Icons.groups_outlined, "Team", _val(task.team?.teamName)),
          _detailRow(Icons.person_outline, "Assigned to",
              _val(task.assignedTo?.userName)),
          _detailRow(Icons.person_add_alt_1_outlined, "Created by",
              _val(task.createdBy?.userName)),
          _detailRow(
              Icons.play_circle_outline, "Allotment", _val(task.allotmentDate)),
          _detailRow(Icons.event_available_outlined, "Due date",
              _val(task.completionDate)),
          _detailRow(Icons.schedule, "Created at", _val(task.createdAt)),
          if (submitted.isNotEmpty)
            _detailRow(Icons.check_circle_outline, "Submitted on", submitted),
        ],
      ),
    );
  }

  Widget _submitCard() {
    return _card(
      title: "Submit Task",
      icon: Icons.upload_file,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: message,
            minLines: 3,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: "Message",
              hintText: "Write your task update...",
              alignLabelWithHint: true,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 16),

          // ---------- ATTACHMENTS ----------
          Consumer<UserDashboardProvider>(
            builder: (context, dash, _) {
              final images = dash.listofImage;
              final files = dash.listOfFiles;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Attachments (${images.length + files.length})",
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.attach_file, size: 18),
                        label: const Text("Attach"),
                        onPressed: () async {
                          FocusScope.of(context).unfocus();
                          final result = await _pickSourceSheet();
                          if (result == 'image') {
                            dash.selectMutliImageFromGallery();
                          } else if (result == 'file') {
                            dash.selectListOfFile();
                          }
                        },
                      ),
                    ],
                  ),
                  if (images.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (int i = 0; i < images.length; i++)
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(images[i]),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                right: 2,
                                top: 2,
                                child: GestureDetector(
                                  onTap: () => dash.clearImageFromList(i),
                                  child: Container(
                                    decoration: const BoxDecoration(
                                        color: Colors.black54,
                                        shape: BoxShape.circle),
                                    child: const Icon(Icons.close,
                                        color: Colors.white, size: 18),
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                  if (files.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    for (int i = 0; i < files.length; i++)
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            Icon(_fileIcon(files[i]),
                                size: 28, color: Colors.indigo),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                files[i].split('/').last,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.cancel, size: 20),
                              onPressed: () => dash.clearListFiles(i),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: 16),

          // ---------- SUBMIT TO ----------
          DropdownButtonFormField<Member>(
            value: selectedMemberToSubmit,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: "Submit to",
              prefixIcon: const Icon(Icons.person_search_outlined),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
            items: widget.members
                .where(
                  (element) =>
                      element.role == "TEAMLEADER".toUpperCase().trim(),
                )
                .map((m) => DropdownMenuItem<Member>(
                      value: m,
                      child: Text(
                        "${m.memberName}  (${m.role})",
                        overflow: TextOverflow.ellipsis,
                      ),
                    ))
                .toList(),
            onChanged: (m) => setState(() => selectedMemberToSubmit = m),
          ),
          const SizedBox(height: 20),

          // ---------- SUBMIT BUTTON ----------
          Consumer<UserProjectProvider>(
            builder: (context, provider, _) {
              if (provider.isSubmitTask || provider.isSubmitFile) {
                return const Center(child: CircularProgressIndicator());
              }
              return SizedBox(
                width: double.infinity,
                height: 46,
                child: FilledButton.icon(
                  icon: const Icon(Icons.send, size: 18),
                  label: const Text("Submit Task",
                      style: TextStyle(fontWeight: FontWeight.w700)),
                  onPressed: _submit,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
