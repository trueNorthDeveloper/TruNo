import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:truenorthflutterfrontend/app/teamLeaderApplication/team_leader_recent_task.dart';
import 'package:truenorthflutterfrontend/app/teamLeaderApplication/team_leader_team_view.dart';
import 'package:truenorthflutterfrontend/app/teamLeaderApplication/user_task_list_page.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/buildCustomText.dart';
import 'package:truenorthflutterfrontend/public/utils/userUtil/size_config.dart';

class TeamLeaderDashboardPage extends StatefulWidget {
  const TeamLeaderDashboardPage({super.key});

  @override
  State<TeamLeaderDashboardPage> createState() =>
      _TeamLeaderDashboardPageState();
}

class _TeamLeaderDashboardPageState extends State<TeamLeaderDashboardPage> {
  // 1. Track which tab is active (0 = Project Overview, 1 = User Statistics)
  int _selectedIndex = 0;
  final List<ChartData> chartData = [
    ChartData('Completed', 60, Colors.green),
    ChartData('In Progress', 25, Colors.orange),
    ChartData('Pending', 15, Colors.red),
  ];
  final List<String> projectItem = [
    "project 1",
    "project 2",
    "project 3",
    "project 4",
    "project 5"
  ];

  final Map<String, List<Map<String, dynamic>>> listOfteamsInTeam = {
    "project 1": [
      {'id': 1, 'name': 'office-team'},
      {'id': 2, 'name': 'site-team'},
    ],
    "project 2": [
      {'id': 3, 'name': 'Hr-team'},
      {'id': 4, 'name': 'manager-team'},
      {'id': 5, 'name': 'ground team'},
    ],
    "project 3": [
      {'id': 3, 'name': 'Hr-team'},
      {'id': 4, 'name': 'manager-team'},
      {'id': 5, 'name': 'ground team'},
    ],
    "project 4": [
      {'id': 3, 'name': 'Hr-team'},
      {'id': 4, 'name': 'manager-team'},
      {'id': 5, 'name': 'ground team'},
    ],
    "project 5": [
      {'id': 3, 'name': 'Hr-team'},
      {'id': 4, 'name': 'manager-team'},
      {'id': 5, 'name': 'ground team'},
    ],
    "project 6": [
      {'id': 3, 'name': 'Hr-team'},
      {'id': 4, 'name': 'manager-team'},
      {'id': 5, 'name': 'ground team'},
    ],
    // Add project 4 & 5 here...
  };
  List<String> summaryName = ["Total:", "Approved:", "Pending:", "Resubmit:"];
  List<String> summaryData = [
    "1120",
    "1222",
    "12992",
    "120",
  ];
  List<Map<String, dynamic>> _selectedTeamList = [];
  final TextEditingController _searchName = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _showList = false;
  final _formKey = GlobalKey<FormState>();
  String? _selectedValue;
  @override
  void dispose() {
    _searchName.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Initially show all names
    _filteredNames = List.from(memberName);
    // 3. Listen to focus changes (clicked vs unfocused)
    _searchFocusNode.addListener(() {
      setState(() {
        _showList = _searchFocusNode.hasFocus;
      });
    });
  }

  Map<String, List<String>>? selectedTeam = {};

  final List<String> memberName = [
    "navendra",
    "rahul",
    "raghav",
    "arnav",
    "ankit",
    "john",
    "henry",
    "maxwell",
    "rusell"
  ];
  List<String> _filteredNames = [];
  void _filterName(String query) {
    final lower = query.toLowerCase().trim();
    setState(() {
      _showList = true;
      if (lower.isEmpty) {
        _filteredNames = List.from(memberName);
      } else {
        _filteredNames = memberName
            .where((name) => name.toLowerCase().contains(lower))
            .toList();
      }
    });
  }

  void _clearSearch() {
    _searchName.clear();
    _filterName('');
  }

//-----------------------------most view item.........
  String? _selectStatus;
  final List<String> status = ["Completed", "pending", "Review", "Overdue"];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SafeArea(
          child: Scaffold(
              backgroundColor: Color(0xFF272930),
              body: Column(
                children: [
                  //top bar it called appbar top of the screen
                  _buildTopBar(),
                  //BUILD USER OVERVIEW AND PROJECT OVERVIEW

                  _buildOverViewButton(),

                  Expanded(
                    child: _buildSelectedView(),
                  ),

                  const Divider(
                    color: Color.fromARGB(255, 156, 155, 153),
                  ),
                ],
              ))),
    );
  }

//---------------------selected widget on selected----------------
  Widget _buildSelectedView() {
    if (_selectedIndex == 0) {
      return Center(child: _buildProjectView());
    } else if (_selectedIndex == 1) {
      return _buildUserStatic();
    } else if (_selectedIndex == 2) {
      return TeamLeaderRecentTask();
    } else {
      return const Center(
        child: Text("No view selected", style: TextStyle(color: Colors.white)),
      );
    }
  }

  //-------------------build user statics--------------------------------------------------
  Widget _buildUserStatic() {
    return Container(
        // height: SizeConFig.screenHeight * 80 / 100,
        decoration: const BoxDecoration(
          color: Color(0xFF272930),
        ),
        child: Column(children: [
          //--------------------user statics search bar---------
          _buildSearchBarWidget(),
          SizedBox(height: SizeConFig.screenHeight * 1 / 100),
          if (_showList) _userViewList(),
          //----------------------showing and most view and export report container
          _buildSearchBarAndExportReport(),
          //---------------------------------------------------------------------

          Expanded(
            child: UserTaskListView(), // <-- Wrap in Expanded here
          ),
        ]));
  }

  //----------------------------------------showing to and most view and export report view
  Widget _buildSearchBarAndExportReport() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: BuildCustomText(
            data: "Showing 10 user report",
            color: Color(0xFF5a5e67),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        _buildMostSearchBar(),
        Container(
          decoration: BoxDecoration(
              color: Color(0xFF2a62ff),
              borderRadius: BorderRadius.circular(20)),
          child: TextButton.icon(
            onPressed: () {
              // Action when pressed
            },
            icon: const Icon(
              Icons.download,
              color: Colors.white,
            ),
            label: const Text(
              'Export  Report',
              style: TextStyle(color: Colors.white),
            ),
            // Optional: Place the icon after the text (defaults to IconAlignment.start)
            iconAlignment: IconAlignment.end,
          ),
        )
      ],
    );
  }

  Widget _buildMostSearchBar() {
    return SizedBox(
      width: SizeConFig.screenWidth * 3 / 10,
      //  height: SizeConFig.screenHeight * 4 / 100,
      child: FormField<String>(
        initialValue: _selectStatus ?? "Most Completed",
        validator: (value) {
          if (_selectStatus == null) {
            return "Select a status";
          }
          return null;
        },
        builder: (FormFieldState<String> state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PopupMenuButton<String>(
                color: const Color(0xFF262b31),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Colors.white24, width: 0.5),
                ),
                constraints:
                    const BoxConstraints(), // Shrinks popup to exact text width
                offset: const Offset(0, 52), // Opens neatly below the field

                onSelected: (String value) {
                  setState(() {
                    _selectStatus = value;
                    //  _selectedTeamList =
                    // listOfteamsInTeam[value] ?? [];
                  });
                  state.didChange(value);
                },
                itemBuilder: (BuildContext context) {
                  return status.map((String option) {
                    return PopupMenuItem<String>(
                      value: option,
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        option,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList();
                },
                // Keeps your exact outlined input box look
                child: InputDecorator(
                  decoration: InputDecoration(
                    isDense: true,
                    //  labelText: 'Select a Project',

                    hint: Text(
                      "Most Completed",
                      style: TextStyle(color: Colors.white),
                    ),
                    labelStyle: const TextStyle(color: Colors.white70),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 14),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 149, 215, 205),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 149, 215, 205),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    errorText: state.errorText,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectStatus ?? "Most Completed",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Color.fromARGB(255, 149, 215, 205),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  //BUILD USER LIST VIEW FOR SHOW NAME
  Widget _userViewList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Material(
        color: Color(0xFF0282c35),
        elevation: 4, // Gives a clean dropdown card shadow
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          // 2. Limits the list height to a maximum of 200 pixels
          constraints: const BoxConstraints(maxHeight: 200),
          child: _filteredNames.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(
                    child: Text(
                      "no matching name",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ),
                )
              : ListView.separated(
                  // 3. Lets the box shrink if there are only 1 or 2 results
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: _filteredNames.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final name = _filteredNames[index];
                    return ListTile(
                      dense: true, // Makes rows slightly more compact
                      leading: CircleAvatar(
                        radius: 16,
                        child: Text(name[0].toUpperCase().trim()),
                      ),
                      title: Text(name),
                      onTap: () {
                        // 4. Fill text, hide list, and close keyboard
                        setState(() {
                          _searchName.text = name;
                          _showList = false;
                        });
                        _searchFocusNode.unfocus();

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Selected: $name')),
                        );
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }

//BUILD SEARCH BAT...........
  Widget _buildSearchBarWidget() {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: TextField(
        controller: _searchName,
        onChanged: _filterName,
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchName.text.isNotEmpty
                ? IconButton(onPressed: _clearSearch, icon: Icon(Icons.clear))
                : null,
            // labelText: 'Search Member',
            hintText: 'Search member name',
            filled: true,
            fillColor: const Color(0xFF282c35),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50),
              borderSide: BorderSide.none,
            )),
      ),
    );
  }
//-----------------------PROJECT OVERVIEW----------------------------------------------------

  Widget _buildProjectView() {
    return Container(
      //  height: SizeConFig.screenHeight * 80 / 100,
      decoration: const BoxDecoration(
        color: Color(0xFF272930),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(width: 0.5),
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFF262b31),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [_buildpieChart(), _buildStatus()],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Divider(
                      height: SizeConFig.screenHeight * 0.1 / 100,
                      color: const Color.fromARGB(255, 108, 108, 108),
                    ),
                  ),
                  _buildChartStatus(),
                  SizedBox(
                    height: SizeConFig.screenHeight * 1 / 100,
                  )
                ],
              ),
            ),
          ),

          // DROP DOWN BOX
          _buildDropDownProjectButton(),
          const SizedBox(height: 1),

          // ✅ Added Expanded here so the ListView fills the remaining height
          Expanded(
            child: _buildShowProjectContent(),
          ),
        ],
      ),
    );
  }

  //END----------------------------------------//-----------------------------------
  //---------------------PROJECT PIE CHART.........
  Widget _buildpieChart() {
    return SizedBox(
      width: SizeConFig.screenWidth * 50 / 100,
      height: SizeConFig.screenHeight * 20 / 100,
      child: SfCircularChart(
        // legend: const Legend(
        //   alignment: ChartAlignment.center,
        //   isVisible: true,
        //   position: LegendPosition.bottom,
        // ),
        tooltipBehavior: TooltipBehavior(enable: true),
        series: <CircularSeries<ChartData, String>>[
          PieSeries<ChartData, String>(
            dataSource: chartData,
            xValueMapper: (ChartData data, _) => data.category,
            yValueMapper: (ChartData data, _) => data.value,
            pointColorMapper: (ChartData data, _) => data.color,
            dataLabelSettings: const DataLabelSettings(
              isVisible: true,
              labelPosition: ChartDataLabelPosition.inside,
            ),
          ),
        ],
      ),
    );
  }

  //END---------------------------------------------------------
  //---------------------------------PROJECT OVERVIEW CHART
  Widget _buildStatus() {
    return Container(
      width: SizeConFig.screenWidth * 40 / 100,
      height: SizeConFig.screenHeight * 15 / 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryWithList(summaryName),
          _buildSummaryWithList(summaryData)
        ],
      ),
    );
  }

  //---------------PROJECT OVERVIEW STATUS -----------------
  Widget _buildChartStatus() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: chartData.map((item) {
        return Row(
          children: [
            Container(
              decoration: BoxDecoration(
                  color: item.color, borderRadius: BorderRadius.circular(10)),
              width: 12,
              height: 12,
            ),
            const SizedBox(width: 6),
            Text(
              '${item.category}',
              style: TextStyle(
                color: item.color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

//--------------------------------PROJECT OVERVIEW DROPDOWNBUTTON------------------------

  Widget _buildDropDownProjectButton() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: FormField<String>(
        initialValue: _selectedValue,
        validator: (value) {
          if (_selectedValue == null) {
            return "Select a project";
          }
          return null;
        },
        builder: (FormFieldState<String> state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PopupMenuButton<String>(
                color: const Color(0xFF262b31),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Colors.white24, width: 0.5),
                ),
                constraints:
                    const BoxConstraints(), // Shrinks popup to exact text width
                offset: const Offset(0, 52), // Opens neatly below the field
                onSelected: (String value) {
                  setState(() {
                    _selectedValue = value;
                    _selectedTeamList = listOfteamsInTeam[value] ?? [];
                  });
                  state.didChange(value);
                },
                itemBuilder: (BuildContext context) {
                  return projectItem.map((String option) {
                    return PopupMenuItem<String>(
                      value: option,
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        option,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList();
                },
                // Keeps your exact outlined input box look
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Select a Project',
                    labelStyle: const TextStyle(color: Colors.white70),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 14),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 149, 215, 205),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Color.fromARGB(255, 149, 215, 205),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    errorText: state.errorText,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedValue ?? '',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Color.fromARGB(255, 149, 215, 205),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
//-----------------on select form drop down project show

  Widget _buildShowProjectContent() {
    if (_selectedTeamList.isEmpty) {
      return Center(
        child: Text(
          "No teams found",
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
        ),
      );
    }

    return Column(
      children: [
        // Show header row above the list when a project is selected
        if (_selectedValue != null && _selectedValue!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Text(
                    "Team in $_selectedValue",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "Tap team to view Member -->",
                  style: TextStyle(
                      color: Color(0xFF5f89c2),
                      fontSize: 15,
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

        // Wrap ListView in Expanded so it fills the remaining space below the header
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: _selectedTeamList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final team = _selectedTeamList[index];

              // Safe extraction of team name and task counts
              final String teamName =
                  (team["name"] ?? "Unnamed Team").toString();
              final int total = team["total"] ?? 110000000000;
              final int pending = team["pending"] ?? 12233213213210;
              final int submitted = team["submitted"] ?? 11222222220;
              final int completed = team["completed"] ?? 12222;

              return Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    print("Clicked team: $teamName");
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TeamLeaderTeamViewScreen(),
                        ));
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Row: Team Name & Arrow
                        Row(
                          children: [
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                teamName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Drill-Down    ',
                                  style: TextStyle(color: Colors.cyan),
                                ),
                                Icon(Icons.arrow_circle_right,
                                    color: Color(0xFF5f89c2), size: 20),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Bottom Row: Task Report Pills
                        Row(
                          children: [
                            _buildTaskBadge("Total", total, Colors.blueGrey),
                            const SizedBox(width: 6),
                            _buildTaskBadge("Pending", pending, Colors.orange),
                            const SizedBox(width: 6),
                            _buildTaskBadge("Review", pending, Colors.orange),
                            const SizedBox(width: 6),
                            _buildTaskBadge(
                                "Completed", submitted, Colors.blue),
                            const SizedBox(width: 6),
                            _buildTaskBadge(
                                "Resubmit", completed, Colors.green),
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
      ],
    );
  }

  Widget _buildSummaryWithList(List<String> status) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: status.map((status) {
          return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child:
                  _buildText(status, Color(0XFF6e727d), FontWeight.w500, 15));
        }).toList());
  }

  Widget _buildTaskBadge(String label, int count, MaterialColor color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(6),
          // ignore: deprecated_member_use
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(
              "$count",
              style: TextStyle(
                overflow: TextOverflow.ellipsis,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: color.shade700,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: color.shade700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

//------------------------------build chnage button
  Widget _buildOverViewButton() {
    return Container(
        decoration: BoxDecoration(
          color: const Color(0xFF363840),
        ),
        height: SizeConFig.screenHeight * 0.07,
        alignment: Alignment.center,
        child: Container(
          color: const Color(0xFF272930),
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildButton(
                text: "Project Overview",
                isSelected: _selectedIndex == 0,
                onPressed: () => setState(() => _selectedIndex = 0),
              ),
              _buildButton(
                text: "User Statistics",
                isSelected: _selectedIndex == 1,
                onPressed: () => setState(() => _selectedIndex = 1),
              ),
              _buildButton(
                  text: "Recent Created Task",
                  isSelected: _selectedIndex == 2,
                  onPressed: () => setState(() => _selectedIndex = 2))
            ],
          ),
        ));
  }

  //------------------------BUTTON FOR CHANGE...........
  Widget _buildButton({
    required String text,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: SizeConFig.screenWidth * 0.25,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          // Switch background color based on selection
          backgroundColor:
              isSelected ? const Color(0xFF336ef3) : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: _buildText(
          text,
          // Switch text color if desired (e.g., white when active, grey when inactive)
          isSelected ? Colors.white : Colors.grey,
          FontWeight.w800,
          10,
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Center(
      child: Container(
        height: SizeConFig.screenHeight * 5 / 100,
        decoration: BoxDecoration(
          color: const Color(0xFF336ef3),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.dashboard, "Task Analytics Hub", fontSize: 17),
            _buildNavItem(Icons.task, "10 Project"),
            _buildNavItem(Icons.person, "20 Teams"),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, {double fontSize = 15}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon,
            color: Colors
                .white), // Added white to match text, remove if black is intended
        const SizedBox(width: 6), // Optional spacing between icon and text
        _buildText(label, Colors.white, FontWeight.w800, fontSize),
      ],
    );
  }

  Widget _buildText(
      String text, Color textColor, FontWeight fontWeight, double fontSize) {
    return BuildCustomText(
      data: text,
      color: textColor,
      fontSize: fontSize,
      fontWeight: fontWeight,

      //  color: Color.fromRGBO(r, g, b, opacity)
    );
  }
}

class ChartData {
  ChartData(this.category, this.value, this.color);
  final String category;
  final double value;
  final Color color;
}
