import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:truenorthflutterfrontend/app/teamLeaderApplication/team_leader_dashBoard_page.dart';
import 'package:truenorthflutterfrontend/app/teamLeaderApplication/team_login_portal.dart';
import 'package:truenorthflutterfrontend/app/userApplication/expenseModule/view/userExpenseScreen.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userAttendanceAndLeaveModule/view/leaveScreen.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userAttendanceAndLeaveModule/view/user_attendance_screen.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userAuthModule/controller/login_provider.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userAuthModule/view/user_logout_screen.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/view/user_work_module_screen.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/view/project_team_and_task_screen.dart';

import 'package:truenorthflutterfrontend/app/userApplication/userHomePageModule/controller/user_dashboard_provider.dart';
import 'package:truenorthflutterfrontend/app/userApplication/userWorkModule/controller/user_project_provider.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/app_image.dart';

import 'package:truenorthflutterfrontend/public/utils/userUtil/mesage_snack_bar.dart';
import 'package:truenorthflutterfrontend/public/config/platform_type.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/size_config.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/text_style.dart';
import 'package:truenorthflutterfrontend/service/token/tokenService.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});
  @override
  State<UserHomePage> createState() => _MyUserhomePage();
}

class _MyUserhomePage extends State<UserHomePage> {
  bool _roleLoaded = false;
  bool _isTeamLeader = false;
  @override
  void initState() {
    super.initState();
    _loadRole();

    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     Provider.of<LoginControll>(context, listen: false).loadUserSession2();
    //   });

    //   Future.microtask(() =>
    //       Provider.of<UserProjectProvider>(context, listen: false)
    //           .fatchUserTask());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<LoginControll>().loadUserSession2();
      context.read<UserProjectProvider>().fatchUserTask();
    });
  }

  //Role is saved in sharredPreference at login time
  Future<void> _loadRole() async {
    bool isLeader = await TokenService.getLeaderRole();
    print("------------------------role");
    print(isLeader);
    if (!mounted) return;
    setState(() {
      _isTeamLeader = isLeader;
      _roleLoaded = true;
    });
  }

  //-------------------------------on app exit--------
  Future<void> _onExitPressed() async {
    final shouldExit = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text('Exit App'),
              content: const Text('Are you sure you want to exit?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('No'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Yes'),
                ),
              ],
            ));
    if (shouldExit == true) {
      SystemNavigator.pop(); // Recommended way to exit
    }
  }

  //---------------on _logout button press
  Future<void> _onLogoutPressed() async {
    final confirmed = await _showLogoutConfirmationDialog(context);
    if (!confirmed || !mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => Logoutui()));
  }

  /// Returns TRUE only when the user confirms logout.
  Future<bool> _showLogoutConfirmationDialog(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text('Logout'),
            content: const Text('Are you sure you want to logout?',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
            actions: [
              TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('No')),
              TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Yes')),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _refresh() async {
    final tasks = context.read<UserProjectProvider>().fatchUserTask();
    final team = _isTeamLeader
        ? context.read<TeamLoginProvider>().fetchTeamLogins()
        : Future.value();
    await Future.wait([tasks, team]);
  }

  @override
  Widget build(BuildContext context) {
    SizeConFig.init(context);
    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;
          _onExitPressed();
        },
        child: Scaffold(
          backgroundColor: Colors.grey.shade50,
          appBar: _buildAppBar(),
          body: SafeArea(
            child: !_roleLoaded
                ? const Center(child: RefreshProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _refresh,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(12),
                      children: [
                        _buildUserLoginSession(),
                        SizedBox(height: SizeConFig.screenHeight * 1 / 100),
                        // // Team leader only
                        if (_isTeamLeader) ...[
                          TeamLoginPortal(),
                          const SizedBox(height: 12),
                        ],
                        _buildQuickActions(),
                        SizedBox(height: SizeConFig.screenHeight * 1 / 100),
                        _buildTaskSection(),
                      ],
                    ),
                  ),
            //  ]),
            // )),
          ),
        ));
  }

//------------------------------quick action.........
  Widget _buildQuickActions() {
    return Consumer<UserDashboardProvider>(
      builder: (context, dash, _) {
        final items = <_ActionItem>[
          _ActionItem(
            'Attendance',
            Icons.access_time,
            () => _open(UserAttendanceScreen()),
          ),
          _ActionItem(
            'Work Module',
            Icons.work_outline,
            () => _open(UserWorkModuleScreen()),
          ),
          _ActionItem(
            'Leave',
            Icons.beach_access_outlined,
            () => _open(LeavescreenUi()),
          ),
          _ActionItem('Instrument Library', Icons.science_outlined, null),
          _ActionItem(
            'Expenses',
            Icons.receipt_long_outlined,
            () => _open(const UserExpenseScreens()),
          ),
          _ActionItem(
            'Project Overview',
            Icons.receipt_long_outlined,
            () => _open(const TeamLeaderDashboardPage()),
          ),
          // _ActionItem('High Priority', Icons.priority_high, null),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Quick Actions',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  tooltip: dash.changeColor ? 'Show' : 'Hide',
                  onPressed: dash.chnageColorOnOff,
                  icon: Icon(
                    Icons.view_agenda,
                    color: dash.changeColor ? Colors.black : Colors.blue,
                  ),
                ),
              ],
            ),
            if (!dash.changeColor)
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                // mainAxisSpacing: 10,
                // crossAxisSpacing: 10,
                // childAspectRatio: 1.05,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.5,
                children: items.map(_buildActionTile).toList(),
              ),
          ],
        );
      },
    );
  }

  void _open(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  Widget _buildActionTile(_ActionItem item) {
    final disabled = item.onTap == null;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: item.onTap ??
          () => ShowTaostMessage.toastMessage(
                context,
                'This Section is under developement and will be available in a future update',
              ),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: disabled ? Colors.grey.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: disabled
                ? Colors.grey.shade300
                : const Color.fromARGB(255, 192, 212, 221),
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              item.icon,
              size: 26,
              color: disabled ? Colors.grey : Colors.blue,
            ),
            const SizedBox(height: 6),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: CustomText.nameOfTextStyle,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTemporayBox(String text, BuildContext context) {
    return GestureDetector(
      onTap: () {
        ShowTaostMessage.toastMessage(context,
            "This Section is under developement and will be available in a future update");
      },
      child: Container(
        height: SizeConFig.screenHeight * 8 / 100,
        width: SizeConFig.screenWidth * 20 / 100,
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color.fromARGB(255, 239, 211, 193),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(255, 192, 212, 221),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: CustomText.nameOfTextStyle,
          ),
        ),
      ),
    );
  }

  // ───────────────────────── Login session header ─────────────────────────
  Widget _buildUserLoginSession() {
    return Consumer<LoginControll>(
      builder: (context, provider, _) {
        if (provider.isLoadingSession) {
          return Center(
            child: LoadingAnimationWidget.inkDrop(
              color: const Color(0xfffb934d),
              size: 50,
            ),
          );
        }
        final user = provider.userLoginInfoModel2;
        if (user == null) {
          return const Center(child: Text('No user data found.'));
        }

        final avatar = Image.asset(Appimage.splash, fit: BoxFit.cover);

        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                ClipOval(
                  child: SizedBox(
                    height: 80,
                    width: 80,
                    child: user.imageURL.isNotEmpty
                        ? Image.network(
                            user.imageURL,
                            fit: BoxFit.cover,
                            loadingBuilder: (c, child, progress) =>
                                progress == null
                                    ? child
                                    : const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                            errorBuilder: (_, __, ___) => avatar,
                          )
                        : avatar,
                  ),
                ),
                const SizedBox(height: 8),
                _infoLine('Hey, ', user.empName, Colors.black),
                _infoLine(
                  'Your Login Time Is: ',
                  user.formattedLoginTime ?? '--',
                  Colors.green,
                ),
                _infoLine(
                  'Ideal Logout Time: ',
                  user.formattedLogoutTime ?? '--',
                  Colors.red,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoLine(String label, String value, Color color) {
    final style = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: color,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: style),
          Flexible(child: Text(value, style: style)),
        ],
      ),
    );
  }
  // Widget buildUserLoginSession() {
  //   return Consumer<LoginControll>(
  //     builder: (context, provider, _) {
  //       if (provider.isLoadingSession) {
  //         return Center(
  //           child: LoadingAnimationWidget.inkDrop(
  //             color: const Color(0xfffb934d),
  //             size: 50,
  //           ),
  //         );
  //       }
  //       final user = provider.userLoginInfoModel2;
  //       if (user == null) {
  //         return const Center(child: Text("No user data found."));
  //       }
  //       final avatar = Image.asset(Appimage.splash, fit: BoxFit.cover);
  //       return Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           ClipOval(
  //             child: user.imageURL.isNotEmpty
  //                 ? Image.network(
  //                     user.imageURL,
  //                     height: SizeConFig.screenHeight * 0.1,
  //                     width: SizeConFig.screenWidth * 0.2,
  //                     fit: BoxFit.cover,
  //                     loadingBuilder: (context, child, loadingProgress) {
  //                       if (loadingProgress == null) return child;
  //                       return const Center(child: CircularProgressIndicator());
  //                     },
  //                     errorBuilder: (context, error, stackTrace) {
  //                       return Image.asset(
  //                         Appimage.splash,
  //                         height: SizeConFig.screenHeight * 0.1,
  //                         width: SizeConFig.screenWidth * 0.2,
  //                         fit: BoxFit.cover,
  //                       );
  //                     },
  //                   )
  //                 : Image.asset(
  //                     Appimage.splash,
  //                     height: SizeConFig.screenHeight * 0.1,
  //                     width: SizeConFig.screenWidth * 0.2,
  //                     fit: BoxFit.cover,
  //                   ),
  //           ),
  //           const SizedBox(height: 10),
  //           customUIandText("Hey,", user.empName, Colors.black),
  //           customUIandText(
  //               "Your Login Time Is: ", user.formattedLoginTime!, Colors.green),
  //           customUIandText(
  //               "Ideal Logout Time: ", user.formattedLogoutTime!, Colors.red),
  //         ],
  //       );
  //     },
  //   );
  // }

  Widget customBox(
    String textMsg,
    BuildContext context, {
    Widget? screenName,
    VoidCallback? onTapCallback,
  }) {
    return GestureDetector(
      onTap: () {
        if (onTapCallback != null) {
          onTapCallback();
        } else if (screenName != null) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => screenName),
          );
        } else {
          ShowTaostMessage.toastMessage(context, textMsg);
        }
      },
      child: Container(
        height: SizeConFig.screenHeight * 8 / 100,
        width: SizeConFig.screenWidth * 20 / 100,
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color.fromARGB(255, 239, 211, 193),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(255, 192, 212, 221),
        ),
        child: Center(
          child: Text(
            textMsg,
            textAlign: TextAlign.center,
            style: CustomText.nameOfTextStyle,
          ),
        ),
      ),
    );
  }

  Future<bool> showLogoutConfirmationDialog(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            // title: const Text("Thanks for  your effective work have a good day"),
            content: Container(
              height: MediaQuery.of(context).size.height * 5 / 100,
              width: 30,
              child: Center(
                child: const Text(
                  "are you sure you want to logout ?",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                ),
              ),
            ),
            actions: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text(
                      "Yes",
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text("No"),
                  ),
                ],
              )
            ],
          ),
        ) ??
        false;
  }

  Widget logoutAnimation() {
    return Center(
      child: LoadingAnimationWidget.inkDrop(
        color: Color(0xfffb934d),
        size: 50,
      ),
    );
  }

//  hey navendra  you can use this function to create a custom UI and text
  customUIandText(String s, String empName, Color colorName) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          s,
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600, color: colorName),
        ),
        Text(
          empName,
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600, color: colorName),
        ),
      ],
    );
  }

  // ───────────────────────── App bar ─────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      title: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.blue,
            child: ClipOval(
              child: Image.asset(Appimage.splash, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'TruNo',
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
          ),
          // if (_isTeamLeader) ...[
          //   const SizedBox(width: 8),
          //   const Chip(
          //     label: Text('Team Leader', style: TextStyle(fontSize: 10)),
          //     visualDensity: VisualDensity.compact,
          //     padding: EdgeInsets.zero,
          //   ),
          // ],
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Search',
          icon: const Icon(Icons.search, color: Colors.black),
          onPressed: () {},
        ),
        IconButton(
          tooltip: 'Notifications',
          icon: const Icon(Icons.notifications_none, color: Colors.black),
          onPressed: () {},
        ),
        IconButton(
          tooltip: 'Logout',
          icon: const Icon(Icons.logout, color: Colors.blue),
          onPressed: _onLogoutPressed,
        ),
      ],
    );
  }

// ───────────────────────── Tasks ─────────────────────────
  Widget _buildTaskSection() {
    return Consumer<UserProjectProvider>(
      builder: (context, proj, _) {
        Widget header = const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'My Tasks',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
        );

        if (proj.isloadingTask) {
          return Column(
            children: [
              header,
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
          );
        }

        if (proj.error != null) {
          return Column(
            children: [
              header,
              Text(describeApiError(proj.error!)),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () =>
                    context.read<UserProjectProvider>().fatchUserTask(),
                child: const Text('Retry'),
              ),
            ],
          );
        }

        final tasks = proj.taskResponse?.data;
        if (tasks == null || tasks.isEmpty) {
          return Column(
            children: [
              header,
              const SizedBox(height: 24),
              const Icon(Icons.refresh, size: 40, color: Colors.grey),
              const SizedBox(height: 8),
              const Text(
                'Pull down to refresh',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 12),
              const Text(
                'No tasks found',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [header, ...tasks.map(_buildTaskCard)],
        );
      },
    );
  }

  Widget _buildTaskCard(dynamic res) {
    final Color priorityColor;
    switch (res.taskPriorityStatus.toLowerCase()) {
      case 'high':
        priorityColor = Colors.red;
        break;
      case 'medium':
        priorityColor = Colors.amber.shade800; // readable on light chip
        break;
      default:
        priorityColor = Colors.green;
    }
    final statusColor = res.taskStatus.toLowerCase() == 'pending'
        ? Colors.orange
        : Colors.green;

    const small = TextStyle(fontSize: 10);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => _open(
          UserProjectTeamScreen(
            projectUid: res.project.projectUid,
            teamUid: res.team.teamUid,
            teamName: res.team.teamName,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                res.taskName,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                res.project.projectName,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Allotment: ${res.allotmentDate}', style: small),
                  Text('Completion: ${res.completionDate}', style: small),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _chip('Priority: ${res.taskPriorityStatus}', priorityColor),
                  _chip('Status: ${res.taskStatus}', statusColor),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String text, Color color) => Chip(
        label: Text(text, style: TextStyle(fontSize: 10, color: color)),
        backgroundColor: color.withValues(alpha: 0.15),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        visualDensity: VisualDensity.compact,
      );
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

      case ApiError.unknown:
      default:
        return "An unknown error occurred.";
    }
  }
}

class _ActionItem {
  final String label;
  final IconData icon;
  final VoidCallback? onTap; // null = "coming soon"
  const _ActionItem(this.label, this.icon, this.onTap);
}
