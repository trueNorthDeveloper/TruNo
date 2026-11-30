import 'package:flutter/material.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/buildCustomText.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/size_config.dart';

class TeamLeaderTeamViewScreen extends StatefulWidget {
  const TeamLeaderTeamViewScreen({super.key});

  @override
  State<TeamLeaderTeamViewScreen> createState() =>
      _TeamLeaderTeamViewScreenState();
}

class _TeamLeaderTeamViewScreenState extends State<TeamLeaderTeamViewScreen> {
  final List<({String title, int count, Color color})> teamTotalReview = [
    (title: "Total", count: 238, color: Colors.blue),
    (title: "Pending", count: 37, color: Colors.orange),
    (title: "Review", count: 23, color: Colors.purple),
    (title: "Completed", count: 176, color: Colors.green),
    (title: "Resubmit", count: 2, color: Colors.red),
  ];

  final List<String> textItem = [
    "All Members",
    "Has Pending",
    "Has Review",
    "Has Resubmit",
    "Has Completed"
  ];
  int _selectedIndex = 0;
  final List<Map<String, dynamic>> tolistItem = [
    {
      "workingReport": "70",
      "name": "Rahul",
      "detail": {
        "Total": "10",
        "Pending": "230",
        "Review": "10",
        "Completed": "110",
        "Rsubmitted": "12"
      }
    },
    {
      "workingReport": "85",
      "name": "Priya",
      "detail": {
        "Total": "15",
        "Pending": "180",
        "Review": "12",
        "Completed": "140",
        "Rsubmitted": "8"
      }
    },
    {
      "workingReport": "60",
      "name": "Amit",
      "detail": {
        "Total": "20",
        "Pending": "210",
        "Review": "15",
        "Completed": "95",
        "Rsubmitted": "14"
      }
    },
    {
      "workingReport": "92",
      "name": "Sneha",
      "detail": {
        "Total": "12",
        "Pending": "120",
        "Review": "5",
        "Completed": "165",
        "Rsubmitted": "4"
      }
    },
    {
      "workingReport": "78",
      "name": "Vikram",
      "detail": {
        "Total": "18",
        "Pending": "195",
        "Review": "9",
        "Completed": "130",
        "Rsubmitted": "11"
      }
    },
    {
      "workingReport": "65",
      "name": "Neha",
      "detail": {
        "Total": "14",
        "Pending": "240",
        "Review": "18",
        "Completed": "88",
        "Rsubmitted": "16"
      }
    },
    {
      "workingReport": "88",
      "name": "Rohan",
      "detail": {
        "Total": "22",
        "Pending": "150",
        "Review": "7",
        "Completed": "152",
        "Rsubmitted": "6"
      }
    },
    {
      "workingReport": "74",
      "name": "Ananya",
      "detail": {
        "Total": "16",
        "Pending": "205",
        "Review": "11",
        "Completed": "118",
        "Rsubmitted": "9"
      }
    },
    {
      "workingReport": "81",
      "name": "Karan",
      "detail": {
        "Total": "19",
        "Pending": "175",
        "Review": "14",
        "Completed": "135",
        "Rsubmitted": "10"
      }
    },
    {
      "workingReport": "69",
      "name": "Pooja",
      "detail": {
        "Total": "11",
        "Pending": "220",
        "Review": "16",
        "Completed": "102",
        "Rsubmitted": "15"
      }
    },
    {
      "workingReport": "95",
      "name": "Arjun",
      "detail": {
        "Total": "25",
        "Pending": "110",
        "Review": "4",
        "Completed": "180",
        "Rsubmitted": "3"
      }
    }
  ];
  //pending task................... list
  final List<Map<String, dynamic>> toPendingTask = [
    {
      "name": "Rahul",
      "totalPending": "3",
      "tasks": [
        {"taskName": "task1", "taskAssignedDate": "01-01-2026"},
        {"taskName": "task2", "taskAssignedDate": "02-01-2026"},
        {"taskName": "task3", "taskAssignedDate": "03-01-2026"},
      ]
    },
    {
      "name": "Priya",
      "totalPending": "2",
      "tasks": [
        {"taskName": "UI Design Review", "taskAssignedDate": "04-01-2026"},
        {"taskName": "API Integration", "taskAssignedDate": "05-01-2026"},
      ]
    },
    {
      "name": "Amit",
      "totalPending": "4",
      "tasks": [
        {"taskName": "Database Backup", "taskAssignedDate": "06-01-2026"},
        {"taskName": "Bug Fixing", "taskAssignedDate": "07-01-2026"},
        {"taskName": "Unit Testing", "taskAssignedDate": "08-01-2026"},
        {"taskName": "Client Demo Prep", "taskAssignedDate": "09-01-2026"},
      ]
    },
    {
      "name": "Sneha",
      "totalPending": "2",
      "tasks": [
        {"taskName": "Login Screen Update", "taskAssignedDate": "10-01-2026"},
        {"taskName": "Payment Gateway Test", "taskAssignedDate": "11-01-2026"},
      ]
    },
    {
      "name": "Vikram",
      "totalPending": "3",
      "tasks": [
        {"taskName": "Server Deployment", "taskAssignedDate": "12-01-2026"},
        {"taskName": "Security Audit", "taskAssignedDate": "13-01-2026"},
        {"taskName": "Performance Tuning", "taskAssignedDate": "14-01-2026"},
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF272930),
      //  appBar: AppBar(),
      body: SafeArea(
          child: Column(
        children: [
          // top bar that is called appp bar of the screen

          _buildAppBar(),
          //---------------------------------------------//TEAM STATICS OVERVIEW...........
          _buildTeamOverView(),
          //list view based on list
          _buildViewListStatusWise(),
          if (_selectedIndex == 0)
            SizedBox(
              height: SizeConFig.screenHeight * 70 / 100,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: tolistItem.length,
                itemBuilder: (context, index) {
                  final item = tolistItem[index];
                  final detail = item['detail'] as Map<String, dynamic>;

                  return SizedBox(
                    height: SizeConFig.screenHeight * 15 / 100,
                    child: Card(
                      color: Color(0xFFffffff),
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item['name'],
                                  style: const TextStyle(
                                    color: Color(0xFF4c5057),
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Chip(
                                  label: Text(
                                    'Report: ${item['workingReport']}%',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  backgroundColor: Color(0xFF66bba3),
                                ),
                              ],
                            ),
                            const Divider(height: 20),
                            Wrap(
                              spacing: 40,
                              runSpacing: 12,
                              children: [
                                _buildStatItem(
                                    'Total', detail['Total'], Colors.blue),
                                _buildStatItem('Pending', detail['Pending'],
                                    Colors.orange),
                                _buildStatItem(
                                    'Review', detail['Review'], Colors.purple),
                                _buildStatItem('Completed', detail['Completed'],
                                    Colors.green),
                                _buildStatItem('Resubmitted',
                                    detail['Rsubmitted'], Colors.red),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          if (_selectedIndex == 1)
            SizedBox(
              height: SizeConFig.screenHeight * 70 / 100,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: toPendingTask.length,
                itemBuilder: (context, index) {
                  final userItem = toPendingTask[index];
                  final List<dynamic> tasks = userItem['tasks'] ?? [];

                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Theme(
                      data: Theme.of(context)
                          .copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        tilePadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        childrenPadding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              userItem['name'],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Chip(
                              label: Text(
                                'Pending: ${userItem['totalPending']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.orange.shade900,
                                ),
                              ),
                              backgroundColor: Colors.orange.shade50,
                            ),
                          ],
                        ),
                        children: [
                          const Divider(height: 12),
                          ...tasks.map((task) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.task_alt,
                                        size: 18,
                                        color: Colors.blue.shade600,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        task['taskName'],
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    task['taskAssignedDate'],
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
        ],
      )),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  //widgetText----------------
  Widget _buildText(
      String text, double fontsize, Color color, FontWeight fontWeight) {
    return BuildCustomText(
      data: text,
      fontSize: fontsize,
      color: color,
      fontWeight: fontWeight,
    );
  }

  //------------------------------------------------top bar
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
        onTap: () => Navigator.pop(context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xff1c2641),
              ),
              child: const Row(
                children: [
                  Icon(Icons.arrow_back, size: 20),
                  SizedBox(width: 8),
                  Text("Back to Overview"),
                ],
              ),
            ),
            BuildCustomText(
              data: "Project 1",
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }

  //---------------------build team static overview
  Widget _buildTeamOverView() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(width: 0.5),
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF262b31),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildText("office-team", 20, Colors.white, FontWeight.w500),
                  Row(
                    children: [
                      _buildText("Team Leader: ", 13, const Color(0xFF5b626c),
                          FontWeight.w500),
                      _buildText("Aditya john", 13, const Color(0xFFa8abb1),
                          FontWeight.w500),
                    ],
                  ),
                ],
              ),
              Column(
                children: [
                  _buildText(
                      "60%", 18, const Color(0xFF4dc59d), FontWeight.w500),
                  _buildText("Done Rate", 12, Colors.white, FontWeight.w300),
                ],
              ),
            ],
          ),
          const Divider(color: Color(0xFF2f3640), height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: teamTotalReview.map((item) {
              return Column(
                children: [
                  _buildText("${item.count}", 18, item.color, FontWeight.bold),
                  const SizedBox(height: 4),
                  _buildText(item.title, 12, Colors.white70, FontWeight.normal),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildViewListStatusWise() {
    return SizedBox(
      height: SizeConFig.screenHeight *
          3 /
          100, // Required when placed inside a vertical layout
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // Sets horizontal scrolling
        itemCount: textItem.length,
        itemBuilder: (context, index) {
          final item = textItem[index];
          return InkWell(
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });

              print(index);
            },
            child: Container(
              height: SizeConFig.screenHeight * 3 / 100,
              width: SizeConFig.screenWidth * 25 / 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color:
                    _selectedIndex == index ? Colors.blue : Color(0xff292d36),
              ),
              child: Center(
                  child: BuildCustomText(
                color: Color(0xFFcfd3dc),
                data: item,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              )),
            ),
          );
        },
      ),
    );
  }
}
