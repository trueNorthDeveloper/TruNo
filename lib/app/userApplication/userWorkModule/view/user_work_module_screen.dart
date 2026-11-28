import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/controller/user_project_provider.dart';
import 'package:truenorthflutterfrontend/app/managerApplication/view/teamLeader_project_review_screen.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/view/project_team_and_task_screen.dart';
import 'package:truenorthflutterfrontend/public/config/platform_type.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/size_config.dart';

class UserWorkModuleScreen extends StatefulWidget {
  const UserWorkModuleScreen({super.key});

  @override
  State<UserWorkModuleScreen> createState() => _UserWorkModuleScreenState();
}

class _UserWorkModuleScreenState extends State<UserWorkModuleScreen> {
  //---------------------comment start-----16-10-26---------------------
  //@override
//   void initState() {
//     super.initState();
//     context.read<LoginControll>().userRole();
//     Future.microtask(() =>
//         Provider.of<UserProjectProvider>(context, listen: false)
//             .fatchAllProjectType());
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Column(
//       children: [
//         SizedBox(
//           height: SizeConFig.screenHeight * 0.05,
//         ),
//         Container(
//           height: SizeConFig.screenHeight * 0.07,

//           //work header text start.....................................
//           child: Row(
//             children: [
//               // Back button area
//               Expanded(
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: IconButton(
//                     onPressed: () => Navigator.pop(context),
//                     icon: Icon(Icons.arrow_back),
//                   ),
//                 ),
//               ),

//               Expanded(
//                 child: Center(
//                   child: Text(
//                     "Work Module",
//                     style: TextStyle(
//                       fontSize: SizeConFig.screenHeight * 0.02,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),

//               const Expanded(child: SizedBox()),
//             ],
//           ),
//         ),
//         SizedBox(
//           height: SizeConFig.screenHeight * 70 / 100,
//           child: Padding(
//             padding: EdgeInsets.all(5.0),
//             child: Consumer<UserProjectProvider>(
//               builder: (context, provider, child) {
//                 // ---------- MAIN LOADING ----------
//                 if (provider.isLoading) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 // ---------- ERROR ----------
//                 if (provider.error != null) {
//                   return Center(
//                     child: Column(
//                       children: [
//                         Text(describeApiError(provider.error!)),
//                         ElevatedButton(
//                             onPressed: () {
//                               Provider.of<UserProjectProvider>(context,
//                                       listen: false)
//                                   .fatchAllProjectType();
//                             },
//                             child: Text("Retry"))
//                       ],
//                     ),
//                   );
//                 }

//                 // ---------- NO PROJECT TYPE ----------
//                 if (provider.projectType == null) {
//                   return const Center(
//                       child: Text("No Project Type Available."));
//                 }

//                 final project = provider.projectType!.data;
//                 final hasProject = project != null && project.isNotEmpty;

//                 return RefreshIndicator(
//                   onRefresh: () async {
//                     await Provider.of<UserProjectProvider>(context,
//                             listen: false)
//                         .fatchAllProjectType();
//                   },
//                   child: hasProject
//                       ? ListView.builder(
//                           itemCount: provider.projectType!.data!.length,
//                           itemBuilder: (context, index) {
//                             final type = provider.projectType!.data![index];
//                             final typeUid = type.tnecProjectTypeUid;

//                             return Card(
//                               child: Column(
//                                 children: [
//                                   // ---------------- HEADER ----------------
//                                   InkWell(
//                                     onTap: () {
//                                       provider.toggleExpand(index);

//                                       // Load projects when first tapped
//                                       if (!provider.userProjects
//                                           .containsKey(typeUid)) {
//                                         provider.fatchAllProjects(typeUid);
//                                       }
//                                     },
//                                     child: Padding(
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal: 12, vertical: 10),
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Text(
//                                                 "${index + 1}.  ", // SERIAL NUMBER
//                                                 style: const TextStyle(
//                                                   fontSize: 13,
//                                                   fontWeight: FontWeight.bold,
//                                                 ),
//                                               ),
//                                               Text(
//                                                 type.tnecProjectTypeName,
//                                                 style: const TextStyle(
//                                                   fontSize: 13,
//                                                   fontWeight: FontWeight.w800,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                           Icon(
//                                             provider.expandedIndex == index
//                                                 ? Icons.arrow_drop_up
//                                                 : Icons.arrow_drop_down,
//                                             size: 28,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),

//                                   // ---------------- EXPANDED SECTION ----------------
//                                   if (provider.expandedIndex == index)
//                                     Builder(builder: (_) {
//                                       // 1️⃣ If data not loaded yet → show loading
//                                       if (!provider.userProjects
//                                           .containsKey(typeUid)) {
//                                         return const Padding(
//                                           padding: EdgeInsets.all(8.0),
//                                           child: CircularProgressIndicator(),
//                                         );
//                                       }

//                                       // 2️⃣ Null safety check
//                                       final projectList =
//                                           provider.userProjects[typeUid]?.data;
//                                       if (projectList == null) {
//                                         return const Padding(
//                                           padding: EdgeInsets.all(8.0),
//                                           child: Text("No projects found."),
//                                         );
//                                       }

//                                       // 3️⃣ Show project list
//                                       return Column(
//                                         children: projectList
//                                             .asMap()
//                                             .entries
//                                             .map((entry) {
//                                           final projectIndex = entry.key;
//                                           final userProject = entry.value;
//                                           final projectUid =
//                                               userProject.tnecProjectUid;
//                                           String projectName =
//                                               userProject.tnecProjectName;
//                                           //  final bool isTeamLeader = true;
//                                           bool isTeamLeader = context
//                                               .read<LoginControll>()
//                                               .isRole;
//                                           // final int pendingTasks = userProject.pendingTaskCount ?? 0;
//                                           // Future.microtask(() =>
//                                           //     Provider.of<UserProjectProvider>(
//                                           //             context,
//                                           //             listen: false)
//                                           //         .fatchAllTaskInTeam(
//                                           //             projectUid, 1));

//                                          // final int pendingTasks = 7;
//                                           return ExpansionTile(
//                                             title: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 SizedBox(
//                                                   width:
//                                                       SizeConFig.screenWidth *
//                                                           30 /
//                                                           100,
//                                                   child: Text(
//                                                     "${projectIndex + 1}. ${userProject.tnecProjectName}",
//                                                     style: const TextStyle(
//                                                       overflow:
//                                                           TextOverflow.ellipsis,
//                                                       decorationThickness: 2.5,
//                                                       decorationStyle:
//                                                           TextDecorationStyle
//                                                               .wavy,
//                                                       fontSize: 12,
//                                                       fontWeight:
//                                                           FontWeight.w500,
//                                                     ),
//                                                   ),
//                                                 ),
// //===========================================================================
// //=============================================================================
// //TODO  will be uncomment during developement Date 23-4-26 commented
// //==========================================================================
// //=========================================================================
// //===========================================================================
//                                                 // TEAM LEADER BUTTON
//                                                 //if (isTeamLeader)
//                                                 //TEAM LEADER PROJECT OVERVIEW AND TASK REVIEW..........................

//                                                 // teamLeaderView(
//                                                 //     projectUid, projectName),

//                                                 //PENDINF TASK CONTAINER BASED ON USER AND TEAMlEADER..............
//                                                 // pendingContainerBuild(
//                                                 //     pendingTasks,
//                                                 //     isTeamLeader)
//                                               ],
//                                             ),

//                                             // When expand → load team
//                                             onExpansionChanged: (expanded) {
//                                               if (expanded &&
//                                                   !provider.projectTeams
//                                                       .containsKey(
//                                                           projectUid)) {
//                                                 provider.fatchProjectTeam(
//                                                     projectUid);
//                                               }
//                                             },

//                                             children: [
//                                               if (provider.isLoadingTeams[
//                                                       projectUid] ==
//                                                   true)
//                                                 const Padding(
//                                                   padding: EdgeInsets.all(8.0),
//                                                   child:
//                                                       CircularProgressIndicator(),
//                                                 )
//                                               else if (provider.projectTeams
//                                                   .containsKey(projectUid))
//                                                 ...provider
//                                                     .projectTeams[projectUid]!
//                                                     .data
//                                                     .map((team) {
//                                                   return ListTile(
//                                                       title: Text(
//                                                         team.teamName,
//                                                         style: const TextStyle(
//                                                             fontSize: 12,
//                                                             fontWeight:
//                                                                 FontWeight
//                                                                     .w600),
//                                                       ),
//                                                       trailing: const Icon(
//                                                           Icons
//                                                               .arrow_forward_ios,
//                                                           size: 16),
//                                                       onTap: () {
//                                                         Navigator.push(
//                                                           context,
//                                                           MaterialPageRoute(
//                                                             builder: (context) =>
//                                                                 UserProjectTeamScreen(
//                                                               teamName:
//                                                                   team.teamName,
//                                                               projectUid:
//                                                                   projectUid,
//                                                               teamUid:
//                                                                   team.teamUid,
//                                                             ),
//                                                           ),
//                                                         );
//                                                       });
//                                                 })
//                                               else
//                                                 const ListTile(
//                                                   title:
//                                                       Text("No teams found."),
//                                                 )
//                                             ],
//                                           );
//                                         }).toList(),
//                                       );
//                                     }),
//                                 ],
//                               ),
//                             );
//                           })
//                       : ListView(
//                           physics: AlwaysScrollableScrollPhysics(),
//                           children: [
//                             const SizedBox(height: 80),
//                             const Icon(Icons.refresh,
//                                 size: 40, color: Colors.grey),
//                             const SizedBox(height: 8),
//                             const Center(
//                               child: Text(
//                                 "Refresh & Load Tasks",
//                                 style:
//                                     TextStyle(fontSize: 14, color: Colors.grey),
//                               ),
//                             ),
//                             const SizedBox(height: 20),
//                             const Center(
//                               child: Text(
//                                 "No tasks found",
//                                 style: TextStyle(
//                                     fontSize: 16, fontWeight: FontWeight.w500),
//                               ),
//                             ),
//                           ],
//                         ),
//                 );
//               },
//             ),
//           ),
//         ),
//         //this for team leader................................................
// //===========================================================================
// //===========================================================================
// //=============================================================================
// //TODO  will be uncomment during developement Date 23-4-26 commented
// //==========================================================================
// //=========================================================================
// //===========================================================================
//         // Consumer<LoginControll>(
//         //   builder: (context, iampro, child) {
//         //     return iampro.isRole
//         //         ? Row(
//         //             mainAxisAlignment: MainAxisAlignment.end,
//         //             children: [
//         //               SizedBox(
//         //                   child: ElevatedButton.icon(
//         //                 onPressed: () {
//         //                   // print(iampro.user?.role);
//         //                   //final role = TokenService.getUserRole();
//         //                   //print(role);
//         //                   Navigator.push(
//         //                       context,
//         //                       MaterialPageRoute(
//         //                         builder: (context) => Createtaskscreen(),
//         //                       ));
//         //                 },
//         //                 label: Text("Create Task"),
//         //                 icon: Icon(Icons.add_task),
//         //               )),
//         //             ],
//         //           )
//         //         : SizedBox();
//         //   },
//         // ),
//       ],
//     ));
//   }

// //TEAM LEADER VIEW FOR PROJECT OVERVIEW...........
//   Widget teamLeaderView(int projectUid, String projectName) {
//     return Stack(children: [
//       InkWell(
//         onTap: () {
//           //here we navigate project over page................
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   TeamleaderProjectReviewScreen(projectName: projectName),
//             ),
//           );

//           // print("project overview${projectUid}");
//         },
//         child: Container(
//           height: SizeConFig.screenHeight * 3 / 100,
//           width: SizeConFig.screenWidth * 30 / 100,
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               color: const Color.fromARGB(255, 228, 225, 225)),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Overview",
//                 style: TextStyle(
//                     fontSize: 10,
//                     color: const Color.fromARGB(255, 16, 225, 23)),
//               ),
//               Text(
//                 "Review=${1}",
//                 style: TextStyle(
//                     fontSize: 10,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w900),
//               )
//             ],
//           ),
//         ),
//       ),
//       Positioned(
//         top: 0,
//         right: 0, // Position at the very top of the Stack
//         child: Icon(
//           Icons.arrow_upward, // Choose your desired arrow icon
//           color: Colors.black,
//           size: 20,
//         ),
//       ),
//       Positioned(
//           top: 18,
//           right: 0, // Position at the very top of the Stack
//           child: Text(
//             "On Tap",
//             style: TextStyle(
//                 fontSize: 10, color: Colors.blue, fontWeight: FontWeight.w800),
//           ))
//     ]);
//   }

// //PENDING TASK CONTAINER FOR USER.........................
//   Widget pendingContainerBuild(int pendingTasks, bool isTeamLeader) {
//     return Container(
//       height: SizeConFig.screenHeight * 2 / 100,
//       width: isTeamLeader == true
//           ? SizeConFig.screenWidth * 15 / 100
//           : SizeConFig.screenWidth * 30 / 100,
//       decoration: BoxDecoration(
//         color: const Color.fromARGB(255, 216, 134, 134),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Center(
//         child: Text(
//           "pending=${pendingTasks}",
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: isTeamLeader ? 8 : 12,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// //REUSED SIZE BOX....................

//   Widget buildSizeBox(int screenHeight, int screenwidth) {
//     return SizedBox(
//       height: SizeConFig.screenHeight * screenHeight / 100,
//       width: SizeConFig.screenWidth * screenwidth / 100,
//     );
//   }

//   String describeApiError(ApiError error) {
//     switch (error) {
//       case ApiError.network:
//         return "No internet connection.";
//       case ApiError.timeout:
//         return "Request timed out.";
//       case ApiError.platform:
//         return "Platform error.";
//       case ApiError.client:
//         return "Client error.";
//       case ApiError.server:
//         return "Server error.";
//       case ApiError.jsonFormat:
//         return "Invalid response format.";

//       case ApiError.unknown:
//       default:
//         return "An unknown error occurred.";
//     }
//   }
  ///comment end 16-10-26...................................................................

  // TODO (23-4-26): uncomment during development - team leader button
  // bottomNavigationBar: Consumer<LoginControll>(
  //   builder: (context, login, _) => login.isRole
  //       ? Padding(
  //           padding: const EdgeInsets.all(8),
  //           child: Align(
  //             alignment: Alignment.centerRight,
  //             child: ElevatedButton.icon(
  //               onPressed: () => Navigator.push(
  //                 context,
  //                 MaterialPageRoute(
  //                     builder: (_) => const Createtaskscreen()),
  //               ),
  //               icon: const Icon(Icons.add_task),
  //               label: const Text("Create Task"),
  //             ),
  //           ),
  //         )
  //       : const SizedBox.shrink(),
  // )
  @override
  void initState() {
    super.initState();
    // Providers call notifyListeners(); never do that while the widget tree
    // is still building. Run after the first frame instead.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
//TODO uncomment later context.read<LoginControll>().userRole();
      context.read<UserProjectProvider>().fatchAllProjectType();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Work Module",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
            child: Padding(
          padding: EdgeInsetsGeometry.all(5.0),
          child: Consumer<UserProjectProvider>(
            builder: (context, provider, _) => _buildBody(provider),
          ),
        )));
  }

  // ------------------------------------------------------------------
  // BODY
  // ------------------------------------------------------------------
  Widget _buildBody(UserProjectProvider provider) {
    // Full-screen spinner only on the very first load. During pull-to-refresh
    // we keep the list on screen so RefreshIndicator can finish properly.
    if (provider.isLoading && provider.projectType == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error with nothing to show.
    if (provider.error != null && provider.projectType == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(describeApiError(provider.error!)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () =>
                  context.read<UserProjectProvider>().fatchAllProjectType(),
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    }

    final projectTypes = provider.projectType?.data ?? [];

    return RefreshIndicator(
      onRefresh: () =>
          context.read<UserProjectProvider>().fatchAllProjectType(),
      child: projectTypes.isEmpty
          ? _emptyView()
          : ListView.builder(
              // Needed so pull-to-refresh works even when the list is short.
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: projectTypes.length,
              itemBuilder: (context, index) {
                final type = projectTypes[index];
                return _projectTypeCard(provider, index, type);
              },
            ),
    );
  }

  Widget _emptyView() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [
        SizedBox(height: 80),
        Icon(Icons.refresh, size: 40, color: Colors.grey),
        SizedBox(height: 8),
        Center(
          child: Text(
            "Pull down to refresh",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ),
        SizedBox(height: 20),
        Center(
          child: Text(
            "No project types found",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  // ------------------------------------------------------------------
  // PROJECT TYPE CARD
  // ------------------------------------------------------------------
  Widget _projectTypeCard(
      UserProjectProvider provider, int index, dynamic type) {
    final typeUid = type.tnecProjectTypeUid;
    final isExpanded = provider.expandedIndex == index;

    return Card(
      child: Column(
        children: [
          InkWell(
            onTap: () {
              provider.toggleExpand(index);
              // Load projects the first time this type is opened.
              if (!provider.userProjects.containsKey(typeUid) &&
                  provider.isLoadingProjects[typeUid] != true) {
                provider.fatchAllProjects(typeUid);
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Text(
                    "${index + 1}.  ",
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: Text(
                      type.tnecProjectTypeName,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w800),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    size: 28,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) _expandedProjects(provider, typeUid),
        ],
      ),
    );
  }

  // ------------------------------------------------------------------
  // PROJECTS UNDER A TYPE
  // ------------------------------------------------------------------
  Widget _expandedProjects(UserProjectProvider provider, dynamic typeUid) {
    if (provider.isLoadingProjects[typeUid] == true) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: CircularProgressIndicator(),
      );
    }

    final projectList = provider.userProjects[typeUid]?.data;

    // Not loaded and not loading -> the request failed. Offer a retry
    // instead of spinning forever.
    if (projectList == null) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Text("Could not load projects."),
            TextButton(
              onPressed: () => provider.fatchAllProjects(typeUid),
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    }

    if (projectList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: Text("No projects found."),
      );
    }

    return Column(
      children: [
        for (int i = 0; i < projectList.length; i++)
          _projectTile(provider, i, projectList[i]),
      ],
    );
  }

  Widget _projectTile(
      UserProjectProvider provider, int projectIndex, dynamic userProject) {
    final projectUid = userProject.tnecProjectUid;
    final String projectName = userProject.tnecProjectName;

    return ExpansionTile(
      // Keeps expansion state stable when the list rebuilds.
      key: PageStorageKey('project_$projectUid'),
      title: Row(
        children: [
          Expanded(
            child: Text(
              "${projectIndex + 1}. $projectName",
              maxLines: 1,
              overflow: TextOverflow.ellipsis, // must be a Text param
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),

          // TODO (23-4-26): uncomment during development
          // if (context.read<LoginControll>().isRole)
          //   _teamLeaderView(projectUid, projectName),
          // _pendingContainer(pendingTasks, isTeamLeader),
        ],
      ),
      onExpansionChanged: (expanded) {
        if (expanded &&
            !provider.projectTeams.containsKey(projectUid) &&
            provider.isLoadingTeams[projectUid] != true) {
          provider.fatchProjectTeam(projectUid);
        }
      },
      children: _teamChildren(provider, projectUid),
    );
  }

  // ------------------------------------------------------------------
  // TEAMS UNDER A PROJECT
  // ------------------------------------------------------------------
  List<Widget> _teamChildren(UserProjectProvider provider, dynamic projectUid) {
    if (provider.isLoadingTeams[projectUid] == true) {
      return const [
        Padding(
          padding: EdgeInsets.all(8.0),
          child: CircularProgressIndicator(),
        ),
      ];
    }

    final teams = provider.projectTeams[projectUid]?.data;
    if (teams == null || teams.isEmpty) {
      return const [ListTile(title: Text("No teams found."))];
    }

    return [
      for (final team in teams)
        ListTile(
          title: Text(
            team.teamName,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UserProjectTeamScreen(
                  teamName: team.teamName,
                  projectUid: projectUid,
                  teamUid: team.teamUid,
                ),
              ),
            );
          },
        ),
    ];
  }

  // ------------------------------------------------------------------
  // TEAM LEADER WIDGETS (currently disabled, see TODO above)
  // ------------------------------------------------------------------
  // ignore: unused_element
  Widget _teamLeaderView(int projectUid, String projectName) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                TeamleaderProjectReviewScreen(projectName: projectName),
          ),
        );
      },
      child: Container(
        width: SizeConFig.screenWidth * 0.30,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: const Color.fromARGB(255, 228, 225, 225),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Overview",
                    style: TextStyle(
                        fontSize: 10, color: Color.fromARGB(255, 16, 225, 23))),
                Text("Review=1",
                    style: TextStyle(
                        fontSize: 10,
                        color: Colors.black,
                        fontWeight: FontWeight.w900)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.arrow_upward, size: 16),
                Text("On Tap",
                    style: TextStyle(
                        fontSize: 10,
                        color: Colors.blue,
                        fontWeight: FontWeight.w800)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ignore: unused_element
  Widget _pendingContainer(int pendingTasks, bool isTeamLeader) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 216, 134, 134),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "pending=$pendingTasks",
        style: TextStyle(
          color: Colors.white,
          fontSize: isTeamLeader ? 8 : 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String describeApiError(ApiError error) {
    switch (error) {
      case ApiError.network:
        return "No internet connection.";
      case ApiError.timeout:
        return "Request timed out.";
      case ApiError.platform:
        return "Platform error.";
      case ApiError.client:
        return "Client error.";
      case ApiError.server:
        return "Server error.";
      case ApiError.jsonFormat:
        return "Invalid response format.";
      default:
        return "An unknown error occurred.";
    }
  }
}
