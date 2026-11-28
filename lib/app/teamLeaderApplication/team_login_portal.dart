// import 'package:flutter/material.dart';

// class TeamMemberLogin {
//   final String name;
//   final String? imageUrl;
//   final String? loginTime; // e.g. "09:42 AM", null = not logged in yet
//   const TeamMemberLogin({required this.name, this.imageUrl, this.loginTime});

//   bool get isLoggedIn => loginTime != null && loginTime!.isNotEmpty;
// }

// /// Provider for the portal. Register it in MultiProvider:
// ///   ChangeNotifierProvider(create: (_) => TeamLoginProvider()),
// class TeamLoginProvider extends ChangeNotifier {
//   bool isLoading = false;
//   String? error;
//   List<TeamMemberLogin> members = [];

//   Future<void> fetchTeamLogins() async {
//     isLoading = true;
//     error = null;
//     notifyListeners();
//     try {
//       // TODO: call your Spring Boot API here and map the response, e.g.
//       // final res = await api.get('/team/logins');
//       // members = res.data.map<TeamMemberLogin>((e) => TeamMemberLogin(
//       //   name: e['empName'], imageUrl: e['imageURL'], loginTime: e['loginTime'],
//       // )).toList();
//       members = [];
//     } catch (e) {
//       error = 'Could not load team logins.';
//     } finally {
//       isLoading = false;
//       notifyListeners();
//     }
//   }
// }

// class TeamLoginPortal extends StatelessWidget {
//   const TeamLoginPortal({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//         child: Scaffold(
//       body: Center(
//         child: Text("TEAMLEADER"),
//       ),
//     ));
//     // return Consumer<TeamLoginProvider>(
//     //   builder: (context, p, _) {
//     //     final loggedIn = p.members.where((m) => m.isLoggedIn).length;

//     //     return Card(
//     //       elevation: 2,
//     //       shape:
//     //           RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//     //       child: Padding(
//     //         padding: const EdgeInsets.all(12),
//     //         child: Column(
//     //           crossAxisAlignment: CrossAxisAlignment.start,
//     //           children: [
//     //             Row(
//     //               children: [
//     //                 const Icon(Icons.groups, color: Colors.blue),
//     //                 const SizedBox(width: 8),
//     //                 const Expanded(
//     //                   child: Text('Team Login Status',
//     //                       style: TextStyle(
//     //                           fontSize: 14, fontWeight: FontWeight.w700)),
//     //                 ),
//     //                 Chip(
//     //                   label: Text('$loggedIn / ${p.members.length} online',
//     //                       style: const TextStyle(fontSize: 11)),
//     //                   visualDensity: VisualDensity.compact,
//     //                   backgroundColor: Colors.green.withValues(alpha: 0.15),
//     //                 ),
//     //               ],
//     //             ),
//     //             const Divider(height: 16),
//     //             if (p.isLoading)
//     //               const Padding(
//     //                 padding: EdgeInsets.all(12),
//     //                 child: Center(child: CircularProgressIndicator()),
//     //               )
//     //             else if (p.error != null)
//     //               Center(
//     //                 child: TextButton.icon(
//     //                   onPressed: p.fetchTeamLogins,
//     //                   icon: const Icon(Icons.refresh),
//     //                   label: Text('${p.error} Retry'),
//     //                 ),
//     //               )
//     //             else if (p.members.isEmpty)
//     //               const Padding(
//     //                 padding: EdgeInsets.all(8),
//     //                 child: Center(
//     //                   child: Text('No team members found',
//     //                       style: TextStyle(color: Colors.grey, fontSize: 12)),
//     //                 ),
//     //               )
//     //             else
//     //               ConstrainedBox(
//     //                 constraints: const BoxConstraints(maxHeight: 220),
//     //                 child: ListView.separated(
//     //                   shrinkWrap: true,
//     //                   itemCount: p.members.length,
//     //                   separatorBuilder: (_, __) => const SizedBox(height: 4),
//     //                   itemBuilder: (_, i) {
//     //                     final m = p.members[i];
//     //                     return ListTile(
//     //                       dense: true,
//     //                       contentPadding: EdgeInsets.zero,
//     //                       leading: CircleAvatar(
//     //                         radius: 16,
//     //                         backgroundImage:
//     //                             (m.imageUrl != null && m.imageUrl!.isNotEmpty)
//     //                                 ? NetworkImage(m.imageUrl!)
//     //                                 : null,
//     //                         child: (m.imageUrl == null || m.imageUrl!.isEmpty)
//     //                             ? Text(m.name.isNotEmpty ? m.name[0] : '?')
//     //                             : null,
//     //                       ),
//     //                       title: Text(m.name,
//     //                           style: const TextStyle(
//     //                               fontSize: 13, fontWeight: FontWeight.w600)),
//     //                       subtitle: Text(
//     //                           m.isLoggedIn
//     //                               ? 'Logged in at ${m.loginTime}'
//     //                               : 'Not logged in',
//     //                           style: const TextStyle(fontSize: 11)),
//     //                       trailing: Icon(Icons.circle,
//     //                           size: 12,
//     //                           color: m.isLoggedIn ? Colors.green : Colors.grey),
//     //                     );
//     //                   },
//     //                 ),
//     //               ),
//     //           ],
//     //         ),
//     //       ),
//     //     );
//     //   },
//     // );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TeamMemberLogin {
  final String name;
  final String? imageUrl;
  final String? loginTime;

  const TeamMemberLogin({
    required this.name,
    this.imageUrl,
    this.loginTime,
  });

  bool get isLoggedIn => loginTime != null && loginTime!.isNotEmpty;
}

class TeamLoginProvider extends ChangeNotifier {
  bool isLoading = false;
  String? error;

  List<TeamMemberLogin> members = [];

  Future<void> fetchTeamLogins() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      // Dummy data - Replace with Spring Boot API later
      await Future.delayed(const Duration(milliseconds: 500));

      members = const [
        TeamMemberLogin(
          name: 'Rahul Sharma',
          loginTime: '09:15 AM',
          imageUrl: 'https://i.pravatar.cc/150?img=12',
        ),
        TeamMemberLogin(
          name: 'Priya Verma',
          loginTime: '09:25 AM',
          imageUrl: 'https://i.pravatar.cc/150?img=47',
        ),
        TeamMemberLogin(
          name: 'Amit Patel',
          loginTime: '09:42 AM',
          imageUrl: 'https://i.pravatar.cc/150?img=11',
        ),
        TeamMemberLogin(
          name: 'Neha Singh',
          loginTime: null,
        ),
        TeamMemberLogin(
          name: 'Vikas Gupta',
          loginTime: '10:05 AM',
        ),
        TeamMemberLogin(
          name: 'Sneha Jain',
          loginTime: null,
        ),
      ];
    } catch (e) {
      error = 'Could not load team logins.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

class TeamLoginPortal extends StatefulWidget {
  const TeamLoginPortal({super.key});

  @override
  State<TeamLoginPortal> createState() => _TeamLoginPortalState();
}

class _TeamLoginPortalState extends State<TeamLoginPortal> {
  bool buttonEnable = false;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<TeamLoginProvider>().fetchTeamLogins();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TeamLoginProvider>(
      builder: (context, p, _) {
        final loggedIn = p.members.where((m) => m.isLoggedIn).length;

        return Card(
          elevation: 2,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.groups_rounded,
                      color: Colors.blue,
                      size: 23,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Team Login Status',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$loggedIn / ${p.members.length} Online',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      icon:buttonEnable==true? Icon(Icons.hide_image):Icon(Icons.unarchive_rounded),
                        onPressed: () {
                          setState(() {
                            buttonEnable = !buttonEnable;
                          });
                        },
                        label:buttonEnable==true? Text("Hide"):Text("Show")),
                  ],
                ),
                const Divider(height: 22),
                if (p.isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (p.error != null)
                  Center(
                    child: TextButton.icon(
                      onPressed: p.fetchTeamLogins,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  )
                else if (p.members.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('No team members found'),
                    ),
                  )
                else
                  buttonEnable == true
                      ? ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: p.members.length,
                          separatorBuilder: (_, __) =>
                              const Divider(height: 12),
                          itemBuilder: (context, index) {
                            final m = p.members[index];

                            return Row(
                              children: [
                                CircleAvatar(
                                  radius: 21,
                                  backgroundColor: Colors.blue.shade50,
                                  backgroundImage: m.imageUrl != null &&
                                          m.imageUrl!.isNotEmpty
                                      ? NetworkImage(m.imageUrl!)
                                      : null,
                                  child:
                                      m.imageUrl == null || m.imageUrl!.isEmpty
                                          ? Text(
                                              m.name.isNotEmpty
                                                  ? m.name[0].toUpperCase()
                                                  : '?',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.blue,
                                              ),
                                            )
                                          : null,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        m.name,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        m.isLoggedIn
                                            ? 'Logged in at ${m.loginTime}'
                                            : 'Not logged in yet',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: m.isLoggedIn
                                              ? Colors.green
                                              : Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: m.isLoggedIn
                                        ? Colors.green
                                        : Colors.grey.shade400,
                                  ),
                                ),
                              ],
                            );
                          },
                        )
                      : SizedBox(),
                const SizedBox(height: 10),
                buttonEnable == true
                    ? Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: p.isLoading ? null : p.fetchTeamLogins,
                          icon: const Icon(Icons.refresh, size: 16),
                          label: const Text(
                            'Refresh Status',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      )
                    : SizedBox()
              ],
            ),
          ),
        );
      },
    );
  }
}
