import 'package:flutter/material.dart';

class TeamLeaderRecentTask extends StatelessWidget {
  const TeamLeaderRecentTask({super.key});
  // Sample task data

  // Sample task data with userName included
  final List<Map<String, String>> recentTasks = const [
    {
      "userName": "Ravindra",
      "taskName": "task for User Auth",
      "description":
          "Connect login and registration endpoints with JWT token storage and refresh handling.",
      "createdDate": "28 Nov 2026",
      "submittedDate": "01 Dec 2026",
      "projectName": "CRM Mobile App",
      "teamName": "Backend & API Team",
      "status": "Pending",
    },
    {
      "userName": "Ananya Sharma",
      "taskName": "Dashboard UI Responsive Fix",
      "description":
          "Resolve layout overflow issues on smaller screens and align status cards properly.",
      "createdDate": "29 Nov 2026",
      "submittedDate": "02 Dec 2026",
      "projectName": "Task Tracker Web",
      "teamName": "Flutter UI Team",
      "status": "Pending",
    },
    {
      "userName": "Vikram Patel",
      "taskName": "Export Report PDF Module",
      "description":
          "Generate downloadable monthly performance summary PDFs for team leaders.",
      "createdDate": "30 Nov 2026",
      "submittedDate": "Not Submitted",
      "projectName": "Analytics Portal",
      "teamName": "Core Dev Team",
      "status": "Pending",
    },
  ];

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.greenAccent;
      case 'overdue':
        return Colors.redAccent;
      case 'in review':
        return Colors.lightBlueAccent;
      case 'pending':
      default:
        return Colors.orangeAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF272930),
      // appBar: AppBar(
      //   backgroundColor: const Color(0xFF262b31),
      //   elevation: 0,
      //   title: const Text(
      //     "Recent Tasks",
      //     style: TextStyle(
      //       color: Colors.white,
      //       fontSize: 18,
      //       fontWeight: FontWeight.bold,
      //     ),
      //   ),
      // ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: recentTasks.length,
        itemBuilder: (context, index) {
          final task = recentTasks[index];
          final userName = task["userName"] ?? "Unknown User";
          final status = task["status"] ?? "Pending";
          final statusColor = _getStatusColor(status);

          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF262b31),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color:
                    const Color.fromARGB(255, 149, 215, 205).withOpacity(0.35),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Header Row: User Name & Status Badge
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 14,
                          backgroundColor:
                              const Color.fromARGB(255, 149, 215, 205),
                          child: Text(
                            userName.isNotEmpty
                                ? userName[0].toUpperCase()
                                : "?",
                            style: const TextStyle(
                              color: Color(0xFF1a1e23),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          userName,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 149, 215, 205),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: statusColor.withOpacity(0.6)),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // 2. Task Name
                Text(
                  task["taskName"] ?? "",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                // 3. Task Description
                Text(
                  task["description"] ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 12),

                // 4. Project Name & Team Name Chips
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _buildMetaTag(
                      icon: Icons.folder_outlined,
                      label: task["projectName"] ?? "",
                    ),
                    _buildMetaTag(
                      icon: Icons.groups_outlined,
                      label: task["teamName"] ?? "",
                    ),
                  ],
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(color: Colors.white12, height: 1),
                ),

                // 5. Footer: Created Date & Submitted Date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDateInfo(
                      label: "Created",
                      date: task["createdDate"] ?? "-",
                    ),
                    _buildDateInfo(
                      label: "Submitted",
                      date: task["submittedDate"] ?? "-",
                      alignEnd: true,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMetaTag({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: const Color.fromARGB(255, 149, 215, 205),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateInfo({
    required String label,
    required String date,
    bool alignEnd = false,
  }) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          date,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
