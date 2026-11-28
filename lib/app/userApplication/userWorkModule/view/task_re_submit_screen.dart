// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userHomePageModule/controller/user_dashboard_provider.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/controller/user_project_provider.dart';
import 'package:truenorthflutterfrontend/app/unUsedButImp/user_list_of_screen.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/mesage_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

// class ResubmitScreen extends StatefulWidget {
//   final int taskId;
//   ResubmitScreen({super.key, required this.taskId});

//   @override
//   State<ResubmitScreen> createState() => _ResubmitScreenState();
// }

// class _ResubmitScreenState extends State<ResubmitScreen> {
//   TextEditingController submitMessageControllerr = TextEditingController();
//   @override
//   void initState() {
//     super.initState();

//     Future.microtask(() =>
//         Provider.of<UserProjectProvider>(context, listen: false)
//             .toviewCompleteTaskProvider(widget.taskId));
//     //          submitMessageControllerr = TextEditingController(
//     //   text: widget.taskData.taskSubmitMessage,
//     // );
//   }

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

//   @override
//   Widget build(BuildContext context) {
//     Provider.of<UserProjectProvider>(context, listen: false);
//     return PopScope(
//         canPop: !context.watch<UserProjectProvider>().isResubmitask,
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
//             appBar: AppBar(),
//             body: SingleChildScrollView(
//                 child: SingleChildScrollView(
//               padding: EdgeInsets.all(10),
//               child: Column(children: [
//                 const Padding(
//                   padding: EdgeInsets.symmetric(vertical: 8.0),
//                   child: Text(
//                     "📝 Task Details ",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//                 Card(
//                     elevation: 2,
//                     margin: const EdgeInsets.all(4),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 12),
//                       child: Column(
//                         children: [
//                           Consumer<UserProjectProvider>(
//                             builder: (context, provider, child) {
//                               if (provider.isComplete) {
//                                 return Center(
//                                     child: const CircularProgressIndicator());
//                               }

//                               final taskInfo =
//                                   provider.completeTaskApiResponse?.data;

//                               if (taskInfo == null)
//                                 return const Text("No task found");

//                               final completionDatee = DateTime.tryParse(taskInfo
//                                   .task!.completionDate!
//                                   .substring(0, 10));
//                               final submittedDatee = DateTime.tryParse(taskInfo
//                                   .submit!.taskSubmittedAt!
//                                   .substring(0, 10));
//                               Duration diffrence =
//                                   submittedDatee!.difference(completionDatee!);
//                               final bool overdue =
//                                   submittedDatee.isAfter(completionDatee);

//                               return Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 10, vertical: 12),
//                                   child: Column(children: [
//                                     _infoRow("TaskName",
//                                         taskInfo.task!.taskName ?? ""),
//                                     _infoRow("Description",
//                                         taskInfo.task!.taskDescription ?? ""),
//                                     _infoRow(
//                                         "Task Priority",
//                                         taskInfo.task!.taskPriorityStatus ??
//                                             ""),
//                                     _infoRow("Task Status",
//                                         taskInfo.task!.taskStatus ?? "",
//                                         colorByValue: true),
//                                     _infoRow(
//                                         "Project",
//                                         taskInfo.task!.project!.projectName ??
//                                             "-"),
//                                     _infoRow("Team",
//                                         taskInfo.task!.team!.teamName ?? "-"),
//                                     _infoRow(
//                                         "Allotment At",
//                                         taskInfo.task!.allotmentDate!
//                                             .substring(0, 10)),
//                                     _infoRow(
//                                         "Completion At",
//                                         taskInfo.task!.completionDate!
//                                             .substring(0, 10)),
//                                     _infoRow(
//                                         "Created By",
//                                         taskInfo.task!.createdBy!.userName ??
//                                             "-"),
//                                     _infoRow(
//                                         "Assigned To",
//                                         taskInfo.task!.assignedTo!.userName ??
//                                             "-"),
//                                     // _infoRow(
//                                     //     "Review",
//                                     //     taskInfo.submit!.submitTo!.userName! +
//                                     //         " ( " +
//                                     //         taskInfo.submit!.taskReviewAt!
//                                     //             .substring(0, 10) +
//                                     //         ")"),
//                                     // _infoRow(
//                                     //     "Submit At",
//                                     //     taskInfo.submit!.taskSubmittedAt!
//                                     //             .substring(0, 10) +
//                                     //         " " +
//                                     //         "( Overdue-" +
//                                     //         diffrence.inDays.toString() +
//                                     //         " " +
//                                     //         "Days )",
//                                     // ),
//                                     _infoRow(
//                                         "submitAt",
//                                         overdue
//                                             ? completionDatee
//                                                     .toString()
//                                                     .substring(0, 10) +
//                                                 "OverDue"
//                                             : completionDatee
//                                                     .toString()
//                                                     .substring(0, 10) +
//                                                 "   " +
//                                                 diffrence.inDays.toString() +
//                                                 "   " +
//                                                 "Days Before"),
//                                     //             .substring(0, 10) +)
//                                     //                    editableField("Submit Message", submitMessageControllerr,
//                                     // maxLines: 3),
//                                     SizedBox(height: 20),
//                                     if (taskInfo.files!.isNotEmpty)
//                                       Card(
//                                         elevation: 2,
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                               BorderRadiusGeometry.circular(12),
//                                         ),
//                                         child: Padding(
//                                           padding: EdgeInsets.all(12.0),
//                                           child: Column(
//                                             children: [
//                                               if (taskInfo.files != null &&
//                                                   taskInfo
//                                                       .files!.isNotEmpty) ...[
//                                                 sectionTitle("Attached Files"),
//                                                 ...taskInfo.files!
//                                                     .asMap()
//                                                     .entries
//                                                     .map((entry) {
//                                                   final index = entry.key;
//                                                   final files = entry.value;
//                                                   return Padding(
//                                                     padding:
//                                                         EdgeInsets.symmetric(
//                                                             vertical: 6),
//                                                     child: Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .spaceBetween,
//                                                       children: [
//                                                         SizedBox(
//                                                           width: MediaQuery.of(
//                                                                       context)
//                                                                   .size
//                                                                   .width *
//                                                               7 /
//                                                               100,
//                                                           child: Text(
//                                                               "File ${index + 1} ${files.mimeType!.split('/').last}",
//                                                               style: TextStyle(
//                                                                   fontSize: 10),
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis),
//                                                         ),
//                                                         ElevatedButton.icon(
//                                                             style:
//                                                                 ElevatedButton
//                                                                     .styleFrom(
//                                                               minimumSize: Size(
//                                                                   10,
//                                                                   50), // Sets minimum width to 200 and height to 50
//                                                             ),
//                                                             icon: Icon(
//                                                                 Icons.download),
//                                                             onPressed: () => _viewFile(
//                                                                 context,
//                                                                 files
//                                                                     .downloadUrll,
//                                                                 files.mimeType,
//                                                                 "view"),
//                                                             label:
//                                                                 Text("view")),
//                                                         ElevatedButton.icon(
//                                                           label:
//                                                               Text("Download"),
//                                                           icon: Icon(
//                                                               Icons.download),
//                                                           onPressed: () =>
//                                                               // _downloadFile(file.downloadUrll),
//                                                               _viewFile(
//                                                                   context,
//                                                                   files
//                                                                       .downloadUrll,
//                                                                   files
//                                                                       .mimeType,
//                                                                   "download"),
//                                                         ),
//                                                         Consumer<
//                                                             UserProjectProvider>(
//                                                           builder: (context,
//                                                               pro, child) {
//                                                             final fileId = files
//                                                                 .fileIdd; // use the file from the map's `entry`

//                                                             final isDeleting = pro
//                                                                 .deletingFileIds
//                                                                 .contains(
//                                                                     fileId);

//                                                             return isDeleting
//                                                                 ? SizedBox(
//                                                                     width: MediaQuery.of(context)
//                                                                             .size
//                                                                             .width *
//                                                                         0.2,
//                                                                     child:
//                                                                         CircularProgressIndicator(),
//                                                                   )
//                                                                 : ElevatedButton
//                                                                     .icon(
//                                                                     label: Text(
//                                                                         "Remove"),
//                                                                     icon: Icon(Icons
//                                                                         .cancel),
//                                                                     onPressed:
//                                                                         () async {
//                                                                       final confirmed =
//                                                                           await showLogoutConfirmationDialog(
//                                                                               context);
//                                                                       if (confirmed) {
//                                                                         await pro
//                                                                             .todeleteFileProvider(fileId);
//                                                                       }
//                                                                     },
//                                                                   );
//                                                           },
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   );
//                                                 }).toList()
//                                               ]
//                                             ],
//                                           ),
//                                         ),
//                                       )
//                                   ]));
//                             },
//                           ),
//                           //HERE WE WILL SUBMIT FILE AND IMAGE FROM GALLERY AND FILE MANAGER.............SHOW UPLOAD BUTTON
//                           Consumer<UserDashboardProvider>(
//                             builder: (context, pro, child) {
//                               if (pro.isImage == false && pro.isFile == false) {
//                                 return Center(
//                                   child: AppButton(
//                                     text: 'Upload File',
//                                     onPressed: () async {
//                                       FocusScope.of(context).unfocus();
//                                       final result =
//                                           await showDialogBoxForImage(context);

//                                       if (result == 'image') {
//                                         pro.selectMutliImageFromGallery();
//                                       } else if (result == 'file') {
//                                         pro.selectListOfFile();
//                                       }
//                                     },
//                                     buttonColor: Colors.blue,
//                                     borderRadius: 80,
//                                     elevation: 4,
//                                     padding: 12,
//                                     fontSize: 12,
//                                     textColor: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                     width:
//                                         MediaQuery.of(context).size.width * 0.3,
//                                     height: 40,
//                                     borderWidth: 0,
//                                   ),
//                                 );
//                               } else {
//                                 return SizedBox();
//                               }
//                             },
//                           ),
//                           //THIS CONSUMER METHOD SHOW MULTIPLE IMAGE FROM GALLERY.................
//                           Consumer<UserDashboardProvider>(
//                             builder: (context, provider, child) {
//                               if (provider.listofImage.isNotEmpty) {
//                                 final images = provider.listofImage;
//                                 return Column(
//                                   children: [
//                                     Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: GridView.builder(
//                                           shrinkWrap: true,
//                                           physics:
//                                               const NeverScrollableScrollPhysics(),
//                                           gridDelegate:
//                                               const SliverGridDelegateWithFixedCrossAxisCount(
//                                             crossAxisCount: 3,
//                                             crossAxisSpacing: 8,
//                                             mainAxisSpacing: 8,
//                                           ),
//                                           itemCount: images.length + 1,
//                                           itemBuilder: (context, index) {
//                                             if (index == images.length) {
//                                               // Add More Button
//                                               return GestureDetector(
//                                                 onTap: () {
//                                                   // provider.pickMoreImages(); // define this in provider
//                                                   provider
//                                                       .selectMutliImageFromGallery();
//                                                 },
//                                                 child: Container(
//                                                   color: Colors.grey[300],
//                                                   child: const Icon(Icons.add,
//                                                       size: 40),
//                                                 ),
//                                               );
//                                             }
//                                             final img = images[index];
//                                             return Stack(
//                                               children: [
//                                                 ClipRRect(
//                                                   borderRadius:
//                                                       BorderRadius.circular(8),
//                                                   child: Image.file(
//                                                     File(img),
//                                                     fit: BoxFit.cover,
//                                                     width: double.infinity,
//                                                     height: double.infinity,
//                                                   ),
//                                                 ),
//                                                 Positioned(
//                                                     right: 0,
//                                                     top: 0,
//                                                     child: GestureDetector(
//                                                         onTap: () {
//                                                           // provider.removeImage(index);
//                                                           context
//                                                               .read<
//                                                                   UserDashboardProvider>()
//                                                               .clearImageFromList(
//                                                                   index);
//                                                         },
//                                                         child: Container(
//                                                           decoration:
//                                                               const BoxDecoration(
//                                                             color:
//                                                                 Colors.black54,
//                                                             shape:
//                                                                 BoxShape.circle,
//                                                           ),
//                                                           child: const Icon(
//                                                             Icons.close,
//                                                             color: Colors.white,
//                                                             size: 20,
//                                                           ),
//                                                         )))
//                                               ],
//                                             );
//                                           },
//                                         ))
//                                   ],
//                                 );
//                               } else {
//                                 return const SizedBox();
//                               }
//                             },
//                           ),
//                           //THIS CONSUMER METHOD SHOW THE FILE LIKE PDF EXCELL ,IMAGE FROM INTERNEL SPACE FROM MOBILE DEVICE AND SHOW ON UI
//                           Consumer<UserDashboardProvider>(
//                             builder: (context, prov, child) {
//                               if (prov.listOfFiles.isNotEmpty) {
//                                 final files = prov.listOfFiles;
//                                 return Column(
//                                   children: [
//                                     Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: ListView.builder(
//                                           shrinkWrap: true,
//                                           physics:
//                                               const NeverScrollableScrollPhysics(),
//                                           itemCount: files.length + 1,
//                                           itemBuilder: (context, index) {
//                                             // final filess = files[index];

//                                             if (index == files.length) {
//                                               return ListTile(
//                                                 leading: CircleAvatar(
//                                                   backgroundColor:
//                                                       Colors.blue.shade100,
//                                                   child: const Icon(Icons.add,
//                                                       color: Colors.blue),
//                                                 ),
//                                                 title: const Text(
//                                                   "Add more files",
//                                                   style: TextStyle(
//                                                       fontWeight:
//                                                           FontWeight.w500),
//                                                 ),
//                                                 onTap: () {
//                                                   prov.selectListOfFile();
//                                                 },
//                                               );
//                                             }
//                                             final file = files[index];
//                                             return ListTile(
//                                               title: buildFileCard(file),
//                                               trailing: IconButton(
//                                                   onPressed: () {
//                                                     prov.clearListFiles(index);
//                                                   },
//                                                   icon: Icon(Icons.cancel)),
//                                             );
//                                           },
//                                         ))
//                                   ],
//                                 );
//                               } else {
//                                 return SizedBox();
//                               }
//                             },
//                           ),
//                           SizedBox(
//                               height:
//                                   MediaQuery.of(context).size.height * 2 / 100),
//                           //THIS TEXT FILED INDICATED TO TEXT MESSAGE.............................................
//                           TextField(
//                             controller: submitMessageControllerr,
//                             decoration: InputDecoration(
//                               hintText: "Task...Message",
//                               hintStyle: TextStyle(
//                                 color: Colors.blueGrey,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                               border: OutlineInputBorder(
//                                 //  borderSide: BorderSide.none,
//                                 borderSide: BorderSide(
//                                     color: const Color.fromARGB(
//                                         255, 191, 195, 189)),
//                                 borderRadius: BorderRadius.all(
//                                   Radius.circular(10),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     )),
//                 //TASK RESUBMIT BUTTON BUTTON NAME SUBMIT.......................
//                 SizedBox(height: MediaQuery.of(context).size.height * 2 / 100),
//                 Consumer<UserProjectProvider>(
//                   builder: (context, provider, child) {
//                     if (provider.isResubmitask || provider.isSubmitFile) {
//                       return const CircularProgressIndicator();
//                     }
//                     return Center(
//                       child: ElevatedButton.icon(
//                           onPressed: () async {
//                             final tasks =
//                                 provider.completeTaskApiResponse?.data;

//                             if (tasks == null) {
//                               ShowTaostMessage.toastMessage(
//                                   context, "Task data not found");
//                               return;
//                             }

//                             if (submitMessageControllerr.text.isEmpty) {
//                               ShowTaostMessage.toastMessage(
//                                   context, "Enter resubmit messsage");
//                             }
//                             Map<String, dynamic> tojson = {
//                               "message": submitMessageControllerr.text
//                                   .toString()
//                                   .trim(),
//                               "submittedTo": tasks.submit!.submitTo!.userUid,
//                               "parent": "Projects",
//                               "child": tasks.task!.project!.projectName,
//                               "team": tasks.task!.team!.teamName,
//                               "userEid": tasks.task!.assignedTo!.userEid,
//                               "taskId": tasks.task!.taskId
//                             };

//                             final userDashBoard =
//                                 context.read<UserDashboardProvider>();

//                             // Collect all files (docs + images)
//                             List<String> files = [
//                               ...userDashBoard.listOfFiles,
//                               ...userDashBoard.listofImage,
//                             ];
//                             //this is out task id
//                             // int taskId = tasks.task!.taskId!;

//                             await provider.toResubmitTask(tojson, files);
//                             if (provider.error != null) {
//                               ShowTaostMessage.toastMessage(
//                                 context,
//                                 "Task submitted, but file upload failed.",
//                               );
//                               return;
//                             }
//                             ShowTaostMessage.toastMessage(
//                                 context, "Submitted Successfully!");

//                             //print(files.length);
//                             //print(tojson);
//                             submitMessageControllerr.clear();
//                             userDashBoard.listOfFiles.clear();
//                             userDashBoard.listofImage.clear();
//                             Navigator.pushReplacement(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => ListOfUiScreen(),
//                               ),
//                             );
//                           },
//                           label: Text(
//                             "submit",
//                             style: TextStyle(
//                                 fontSize: 15, fontWeight: FontWeight.w600),
//                           )),
//                     );
//                   },
//                 )
//               ]),
//             ))));
//   }

//   //OPEN DIALOG BOX FOR CONFORMATION ASK USE WANT DELETE OR NOT DELETE...
//   Future<bool> showLogoutConfirmationDialog(BuildContext context) async {
//     return await showDialog<bool>(
//           context: context,
//           barrierDismissible: false,
//           builder: (context) => AlertDialog(
//             // title: const Text("Thanks for  your effective work have a good day"),
//             content: const Text("Do you want to remove this file"),
//             actions: <Widget>[
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   TextButton(
//                     onPressed: () => Navigator.of(context).pop(true),
//                     child: const Text("Yes"),
//                   ),
//                   TextButton(
//                     onPressed: () => Navigator.of(context).pop(false),
//                     child: const Text("No"),
//                   ),
//                 ],
//               )
//             ],
//           ),
//         ) ??
//         false;
//   }

//   Future<void> _viewFile(BuildContext context, String? downloadUrl,
//       String? mimeType, String action) async {
//     try {
//       // Check for null or empty
//       if (downloadUrl == null ||
//           downloadUrl.isEmpty ||
//           mimeType == null ||
//           mimeType.isEmpty) {
//         ShowTaostMessage.toastMessage(context, "Invalid file ");
//         return;
//       }

//       // Check internet connection
//       final connectivityResult = await Connectivity().checkConnectivity();
//       if (connectivityResult == ConnectivityResult.none) {
//         ShowTaostMessage.toastMessage(context, "No internet connection.");
//         return;
//       }

//       // Open images in preview
//       if (action == "view") {
//         if (mimeType.startsWith("image/")) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => Scaffold(
//                 appBar: AppBar(title: const Text('Image Preview')),
//                 body: Center(
//                   child: Image.network(
//                     downloadUrl,
//                     fit: BoxFit.contain,
//                     loadingBuilder: (context, child, loadingProgress) {
//                       if (loadingProgress == null) return child;

//                       final totalBytes = loadingProgress.expectedTotalBytes;
//                       final loadedBytes = loadingProgress.cumulativeBytesLoaded;
//                       final progress =
//                           totalBytes != null ? loadedBytes / totalBytes : null;
//                       final percentage =
//                           progress != null ? (progress * 100).toInt() : null;

//                       return Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CircularProgressIndicator(value: progress),
//                           const SizedBox(height: 12),
//                           Text(
//                             percentage != null ? "$percentage%" : "Loading...",
//                             style: const TextStyle(fontSize: 16),
//                           ),
//                         ],
//                       );
//                     },
//                     errorBuilder: (context, error, stackTrace) {
//                       return const Center(
//                         child: Icon(Icons.error, color: Colors.red, size: 50),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ),
//           );
//         } else if (mimeType.startsWith("application/")) {
//           // we wil show pdf or any types of document........like pdf
//         }
//       }

//       // Open PDFs in browser or viewer
//       else if (action == "download") {
//         //there are two condtions like download  downlaod img and pdf....................

//         final uri = Uri.parse(downloadUrl);
//         if (await canLaunchUrl(uri)) {
//           await launchUrl(uri, mode: LaunchMode.externalApplication);
//         } else {
//           ShowTaostMessage.toastMessage(context, "Could not open PDF file.");
//         }
//       }

//       // else if (action == "download") {
//       //   // For other file types, attempt to download
//       //   final status = await Permission.storage.request();

//       //   if (!status.isGranted) {

//       //     ShowTaostMessage.toastMessage(context, "Storage permission denied.");
//       //     return;
//       //   }
//       //   final http.Response response = await http.get(Uri.parse(downloadUrl));
//       //   if (response.statusCode != 200) {
//       //     ShowTaostMessage.toastMessage(context, "Download failed.");
//       //     return;
//       //   }
//       //   final fileName = downloadUrl.split('/').last;
//       //   // final downloadsPath = await getDownloadPath();
//       //   final dir = await getExternalStorageDirectory();
//       //   if (dir == null) {
//       //     ShowTaostMessage.toastMessage(context, "Could not access storage.");
//       //     return;
//       //   }
//       //   final dowloadPath = await getExternalStorageDirectory();
//       //   final filePath = "$dowloadPath/$fileName";

//       //   final file = File(filePath);
//       //   await file.writeAsBytes(response.bodyBytes);

//       //   ShowTaostMessage.toastMessage(context, "File downloaded to: $filePath");
//       // } else {
//       //   ShowTaostMessage.toastMessage(context, "Unsupported file type.");
//       // }
//     } on PlatformException catch (e) {
//       debugPrint("PlatformException: $e");
//       ShowTaostMessage.toastMessage(context, "Platform error: ${e.message}");
//     } on NetworkImageLoadException catch (e) {
//       debugPrint("NetworkImageLoadException: $e");
//       ShowTaostMessage.toastMessage(context, "Image could not be loaded.");
//     } on TimeoutException catch (e) {
//       debugPrint("TimeoutException: $e");
//       ShowTaostMessage.toastMessage(context, "Request timed out.");
//     }

//     // General exceptions
//     on FormatException catch (e) {
//       debugPrint("FormatException: $e");
//       ShowTaostMessage.toastMessage(context, "Invalid URL format.");
//     } on Exception catch (e) {
//       debugPrint("Exception: $e");
//       ShowTaostMessage.toastMessage(context, "Something went wrong.");
//     }

//     // Catch all errors (not recommended unless you're logging properly)
//     catch (e) {
//       debugPrint("Unknown error: $e");
//       ShowTaostMessage.toastMessage(context, "Unexpected error occurred.");
//     }
//   }
// // this Function get platfrom information..........................

//   Widget sectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Align(
//         alignment: Alignment.centerLeft,
//         child: Text(title,
//             style: TextStyle(
//                 fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal)),
//       ),
//     );
//   }

//   Widget _infoRow(String title, String value,
//       {bool isMultiLine = false, bool colorByValue = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment:
//             isMultiLine ? CrossAxisAlignment.start : CrossAxisAlignment.center,
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               "$title:",
//               style: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value.isEmpty ? "-" : value,
//               maxLines: isMultiLine ? 3 : 1,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 fontSize: 13,
//                 color: colorByValue
//                     ? (value == "null" ? Colors.green : Colors.red)
//                     : Colors.black87,
//               ),
//             ),
//           ),
//         ],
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
// }

// keep your other imports: UserProjectProvider, UserDashboardProvider,
// ShowTaostMessage, ListOfUiScreen

class ResubmitScreen extends StatefulWidget {
  final int taskId;
  const ResubmitScreen({super.key, required this.taskId});

  @override
  State<ResubmitScreen> createState() => _ResubmitScreenState();
}

class _ResubmitScreenState extends State<ResubmitScreen> {
  final TextEditingController _message = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // start with no leftover attachments from another screen
      context.read<UserDashboardProvider>().clearAttachments();
      context
          .read<UserProjectProvider>()
          .toviewCompleteTaskProvider(widget.taskId);
    });
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------------
  // HELPERS
  // ------------------------------------------------------------------
  String _val(String? v) => (v == null || v.trim().isEmpty) ? '-' : v.trim();

  /// "2026-10-22T10:30:00" -> "2026-10-22" (safe on null / short strings)
  String _date(String? v) {
    if (v == null || v.trim().isEmpty) return '-';
    return v.length >= 10 ? v.substring(0, 10) : v;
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

  /// (text, color) describing how the previous submission compared to due date
  (String, Color) _timing(String? dueRaw, String? submittedRaw) {
    final due = DateTime.tryParse(_date(dueRaw));
    final sub = DateTime.tryParse(_date(submittedRaw));
    if (due == null || sub == null) return ('-', Colors.blueGrey);
    final days = sub.difference(due).inDays;
    if (days > 0)
      return ('$days day${days == 1 ? '' : 's'} overdue', Colors.red);
    if (days == 0) return ('Submitted on due date', Colors.green);
    return ('${-days} day${days == -1 ? '' : 's'} early', Colors.green);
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

  Future<bool> _confirm(String text, String yes) async {
    return await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            content: Text(text),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text("Cancel")),
              FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(yes)),
            ],
          ),
        ) ??
        false;
  }

  // ------------------------------------------------------------------
  // VIEW / DOWNLOAD FILE
  // ------------------------------------------------------------------
  Future<void> _openFile(String? url, String? mimeType,
      {required bool download}) async {
    if (url == null || url.isEmpty || mimeType == null || mimeType.isEmpty) {
      ShowTaostMessage.toastMessage(context, "Invalid file");
      return;
    }

    try {
      // works with connectivity_plus 5.x (single value) and 6.x (list)
      final dynamic r = await Connectivity().checkConnectivity();
      final offline = r is List
          ? r.contains(ConnectivityResult.none)
          : r == ConnectivityResult.none;
      if (offline) {
        if (!mounted) return;
        ShowTaostMessage.toastMessage(context, "No internet connection.");
        return;
      }
      if (!mounted) return;

      if (!download && mimeType.startsWith("image/")) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Scaffold(
              appBar: AppBar(title: const Text('Image Preview')),
              body: Center(
                child: InteractiveViewer(
                  child: Image.network(
                    url,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      final total = progress.expectedTotalBytes;
                      final value = total != null
                          ? progress.cumulativeBytesLoaded / total
                          : null;
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(value: value),
                          const SizedBox(height: 12),
                          Text(value != null
                              ? "${(value * 100).toInt()}%"
                              : "Loading..."),
                        ],
                      );
                    },
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.error, color: Colors.red, size: 50),
                  ),
                ),
              ),
            ),
          ),
        );
        return;
      }

      // PDFs / documents (and "download") open in the external app/browser
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else if (mounted) {
        ShowTaostMessage.toastMessage(context, "Could not open the file.");
      }
    } on FormatException {
      if (mounted)
        ShowTaostMessage.toastMessage(context, "Invalid URL format.");
    } on TimeoutException {
      if (mounted) ShowTaostMessage.toastMessage(context, "Request timed out.");
    } catch (e) {
      debugPrint("openFile error: $e");
      if (mounted)
        ShowTaostMessage.toastMessage(context, "Something went wrong.");
    }
  }

  // ------------------------------------------------------------------
  // RESUBMIT
  // ------------------------------------------------------------------
  Future<void> _resubmit(dynamic info) async {
    FocusScope.of(context).unfocus();

    final msg = _message.text.trim();
    if (msg.isEmpty) {
      ShowTaostMessage.toastMessage(context, "Enter resubmit message");
      return; // (the old code was missing this return)
    }

    final submitTo = info.submit?.submitTo?.userUid;
    if (submitTo == null) {
      ShowTaostMessage.toastMessage(context, "Reviewer not found");
      return;
    }

    final provider = context.read<UserProjectProvider>();
    final dash = context.read<UserDashboardProvider>();

    final body = <String, dynamic>{
      "message": msg,
      "submittedTo": submitTo,
      "parent": "Projects",
      "child": info.task!.project!.projectName,
      "team": info.task!.team!.teamName,
      "userEid": info.task!.assignedTo!.userEid,
      "taskId": info.task!.taskId,
    };

    final files = [...dash.listOfFiles, ...dash.listofImage];

    await provider.toResubmitTask(body, files);
    if (!mounted) return;

    if (provider.error != null) {
      ShowTaostMessage.toastMessage(context,
          "Resubmit failed or a file upload failed. Please try again.");
      return;
    }

    ShowTaostMessage.toastMessage(context, "Resubmitted successfully!");
    _message.clear();
    dash.clearAttachments();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ListOfUiScreen()),
    );
  }

  Future<void> _removeServerFile(
      UserProjectProvider pro, dynamic fileId) async {
    final ok = await _confirm("Do you want to remove this file?", "Remove");
    if (ok) await pro.todeleteFileProvider(fileId);
  }

  // ------------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProjectProvider>();

    return PopScope(
      canPop: !provider.isResubmitask,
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
          title: const Text("Resubmit Task"),
          centerTitle: true,
          elevation: 0,
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: _body(provider),
        ),
      ),
    );
  }

  Widget _body(UserProjectProvider provider) {
    if (provider.isComplete) {
      return const Center(child: CircularProgressIndicator());
    }

    final info = provider.completeTaskApiResponse?.data;

    if (info == null || info.task == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("No task found"),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => context
                  .read<UserProjectProvider>()
                  .toviewCompleteTaskProvider(widget.taskId),
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    }

    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.all(16),
      children: [
        _headerCard(info),
        const SizedBox(height: 12),
        _taskInfoCard(info),
        const SizedBox(height: 12),
        _previousSubmissionCard(info, provider),
        const SizedBox(height: 12),
        _newSubmissionCard(),
        const SizedBox(height: 16),
        _submitButton(info, provider),
        const SizedBox(height: 24),
      ],
    );
  }

  // ------------------------------------------------------------------
  // CARDS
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
        
        // ignore: deprecated_member_use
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

  Widget _row(IconData icon, String label, String value, {Color? valueColor}) {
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
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: valueColor)),
          ),
        ],
      ),
    );
  }

  Widget _headerCard(dynamic info) {
    final task = info.task;
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_val(task.taskName),
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _chip("Resubmit", Colors.deepOrange, icon: Icons.replay),
            _chip("Priority: ${_val(task.taskPriorityStatus)}",
                _priorityColor(task.taskPriorityStatus),
                icon: Icons.priority_high),
          ]),
        ],
      ),
    );
  }

  Widget _taskInfoCard(dynamic info) {
    final task = info.task;
    return _card(
      title: "Task Information",
      icon: Icons.info_outline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_val(task.taskDescription),
              style: TextStyle(
                  fontSize: 14, height: 1.4, color: Colors.grey.shade800)),
          const Divider(height: 24),
          _row(Icons.flag_outlined, "Status", _val(task.taskStatus)),
          _row(Icons.folder_outlined, "Project",
              _val(task.project?.projectName)),
          _row(Icons.groups_outlined, "Team", _val(task.team?.teamName)),
          _row(Icons.person_outline, "Assigned to",
              _val(task.assignedTo?.userName)),
          _row(Icons.person_add_alt_1_outlined, "Created by",
              _val(task.createdBy?.userName)),
          _row(Icons.play_circle_outline, "Allotment",
              _date(task.allotmentDate)),
          _row(Icons.event_available_outlined, "Due date",
              _date(task.completionDate)),
        ],
      ),
    );
  }

  Widget _previousSubmissionCard(dynamic info, UserProjectProvider provider) {
    final submit = info.submit;
    final (timingText, timingColor) =
        _timing(info.task?.completionDate, submit?.taskSubmittedAt);
    final List serverFiles = info.files ?? [];

    return _card(
      title: "Previous Submission",
      icon: Icons.history,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _row(Icons.person_search_outlined, "Reviewer",
              _val(submit?.submitTo?.userName)),
          _row(Icons.schedule, "Submitted on", _date(submit?.taskSubmittedAt)),
          _row(Icons.timelapse, "Timing", timingText, valueColor: timingColor),
          _row(Icons.rate_review_outlined, "Reviewed on",
              _date(submit?.taskReviewAt)),
          const SizedBox(height: 8),
          Text("Attached files (${serverFiles.length})",
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54)),
          const SizedBox(height: 6),
          if (serverFiles.isEmpty)
            const Text("No attached files.",
                style: TextStyle(fontSize: 13, color: Colors.grey))
          else
            for (int i = 0; i < serverFiles.length; i++)
              _serverFileTile(i, serverFiles[i], provider),
        ],
      ),
    );
  }

  Widget _serverFileTile(int index, dynamic f, UserProjectProvider provider) {
    final mime = (f.mimeType ?? '') as String;
    final isDeleting = provider.deletingFileIds.contains(f.fileIdd);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(_fileIcon(mime.split('/').last), size: 28, color: Colors.indigo),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "File ${index + 1} (${mime.isEmpty ? 'file' : mime.split('/').last})",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13),
            ),
          ),
          if (isDeleting)
            const Padding(
              padding: EdgeInsets.all(12),
              child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2)),
            )
          else ...[
            IconButton(
              tooltip: "View",
              icon: const Icon(Icons.visibility_outlined, size: 20),
              onPressed: () =>
                  _openFile(f.downloadUrll, f.mimeType, download: false),
            ),
            IconButton(
              tooltip: "Download",
              icon: const Icon(Icons.download_outlined, size: 20),
              onPressed: () =>
                  _openFile(f.downloadUrll, f.mimeType, download: true),
            ),
            IconButton(
              tooltip: "Remove",
              icon:
                  const Icon(Icons.delete_outline, size: 20, color: Colors.red),
              onPressed: () => _removeServerFile(provider, f.fileIdd),
            ),
          ],
        ],
      ),
    );
  }

  Widget _newSubmissionCard() {
    return _card(
      title: "Resubmit",
      icon: Icons.upload_file,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _message,
            minLines: 3,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: "Message",
              hintText: "What did you change or fix?",
              alignLabelWithHint: true,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 16),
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
                      Text("New attachments (${images.length + files.length})",
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w600)),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.attach_file, size: 18),
                        label: const Text("Attach"),
                        onPressed: () async {
                          FocusScope.of(context).unfocus();
                          final r = await _pickSourceSheet();
                          if (r == 'image') {
                            dash.selectMutliImageFromGallery();
                          } else if (r == 'file') {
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
                          Stack(children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(File(images[i]),
                                  width: 80, height: 80, fit: BoxFit.cover),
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
                          ]),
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
                        child: Row(children: [
                          Icon(_fileIcon(files[i]),
                              size: 28, color: Colors.indigo),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(files[i].split('/').last,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.cancel, size: 20),
                            onPressed: () => dash.clearListFiles(i),
                          ),
                        ]),
                      ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _submitButton(dynamic info, UserProjectProvider provider) {
    if (provider.isResubmitask || provider.isSubmitFile) {
      return const Center(child: CircularProgressIndicator());
    }
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: FilledButton.icon(
        icon: const Icon(Icons.send, size: 18),
        label: const Text("Resubmit Task",
            style: TextStyle(fontWeight: FontWeight.w700)),
        onPressed: () => _resubmit(info),
      ),
    );
  }
}
