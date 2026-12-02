// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:truenorthflutterfrontend/app/teamLeaderApplication/team_leader_task_detail.dart';

import 'package:truenorthflutterfrontend/public/utils/userUtil/size_config.dart';

class UserTaskListView extends StatelessWidget {
  final List<Map<String, dynamic>> searchItem = [
    {
      "user": "ravindra",
      "totalTask": "12",
      "pending": "10",
      "completed": "120",
      "review": "15",
      "resubmit": "12",
      "overdue": 5,
      "totalPrject": "10",
      "toalTeam": "2",
      "completionRate": "60%"
    },
    {
      "user": "henry",
      "totalTask": "12",
      "pending": "10",
      "completed": "120",
      "review": "15",
      "resubmit": "12",
      "overdue": 5,
      "totalPrject": "10",
      "toalTeam": "2",
      "completionRate": "60%"
    },
    {
      "user": "jack",
      "totalTask": "12",
      "pending": "10",
      "completed": "120",
      "review": "15",
      "resubmit": "12",
      "overdue": 5,
      "totalPrject": "10",
      "toalTeam": "2",
      "completionRate": "60%"
    },
    {
      "user": "kinjack",
      "totalTask": "12",
      "pending": "10",
      "completed": "120",
      "review": "15",
      "resubmit": "12",
      "overdue": 5,
      "totalPrject": "10",
      "toalTeam": "2",
      "completionRate": "60%"
    },
    {
      "user": "shivam",
      "totalTask": "12",
      "pending": "10",
      "completed": "120",
      "review": "15",
      "resubmit": "12",
      "overdue": 5,
      "totalPrject": "10",
      "toalTeam": "2",
      "completionRate": "60%"
    }
  ];
  UserTaskListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: searchItem.length,
      itemBuilder: (context, index) {
        final item = searchItem[index];

        return Center(
          child: SizedBox(
            height: SizeConFig.screenHeight * 35 / 100,
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF262b31),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color:
                      const Color.fromARGB(255, 149, 215, 205).withOpacity(0.4),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Header: User Name & Completion Rate Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor:
                                const Color.fromARGB(255, 149, 215, 205),
                            child: Text(
                              item["user"].toString()[0].toUpperCase(),
                              style: const TextStyle(
                                color: Color(0xFF1a1e23),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            item["user"].toString().toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.teal.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color.fromARGB(255, 149, 215, 205),
                          ),
                        ),
                        child: Text(
                          "${item["completionRate"]} Done",
                          style: const TextStyle(
                            color: Color.fromARGB(255, 149, 215, 205),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // 2. Subtitle Metadata (Projects, Teams, Total Tasks)
                  Text(
                    "Tasks: ${item["totalTask"]}  •  Projects: ${item["totalPrject"]}  •  Teams: ${item["toalTeam"]}",
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 3. 2x2 Status Grid
                  Expanded(
                    child: Column(
                      children: [
                        // Row 1 of 2x2 Grid
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildStatusBox(
                                  title: "Completed",
                                  count: item["completed"].toString(),
                                  statusColor: Colors.greenAccent,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildStatusBox(
                                  title: "Pending",
                                  count: item["pending"].toString(),
                                  statusColor: Colors.orangeAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Row 2 of 2x2 Grid
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildStatusBox(
                                  title: "In Review",
                                  count: item["review"].toString(),
                                  statusColor: Colors.lightBlueAccent,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildStatusBox(
                                  title: "Overdue",
                                  count: item["overdue"].toString(),
                                  statusColor: Colors.redAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                  TextButton.icon(
                    icon: const Icon(Icons.forward),
                    label: const Text("Task Details"),
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) => const UserTaskDetailSheet(
                          userName: "Navendra Sharma",
                          initials: "NS",
                          // subtitleStats is optional now; leave it out to use computed values
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusBox({
    required String title,
    required String count,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.5), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            count,
            style: TextStyle(
              color: statusColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
