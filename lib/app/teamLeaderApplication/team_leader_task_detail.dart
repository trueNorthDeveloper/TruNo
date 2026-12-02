import 'package:flutter/material.dart';

class UserTaskDetailSheet extends StatefulWidget {
  final String userName;
  final String initials;

  /// If null, the subtitle is computed from the task list.
  final String? subtitleStats;
  final VoidCallback? onExport;

  const UserTaskDetailSheet({
    super.key,
    this.userName = "Navendra Sharma",
    this.initials = "NS",
    this.subtitleStats,
    this.onExport,
  });

  @override
  State<UserTaskDetailSheet> createState() => _UserTaskDetailSheetState();
}

class _UserTaskDetailSheetState extends State<UserTaskDetailSheet> {
  static const List<String> _filters = [
    "All",
    "Pending",
    "Completed",
    "Review",
    "Revision",
  ];

  String _selectedFilter = "All";
  int _expandedIndex = 0; // First card expanded by default

  final List<Map<String, String>> _tasks = [
    {
      "id": "#TSK-101",
      "priority": "High",
      "status": "Pending",
      "title": "create map",
      "project": "indore",
      "team": "office-team",
      "date": "Today, 6:00 PM",
      "description":
          "Resolve intermittent 401 errors when multiple mobile clients request token rotation simultaneously under high concurrency.",
      "notes": "prepare map",
    },
    {
      "id": "#TSK-102",
      "priority": "Medium",
      "status": "Pending",
      "title": "Real-time Event Batching Pipeline",
      "project": "Mobile Analytics SDK",
      "team": "Mobile Squad",
      "date": "Tomorrow",
      "description":
          "Batch client telemetry events every 5 seconds or 50 events to reduce battery drain and network overhead.",
      "notes": "Queue buffer implemented; unit tests pending review.",
    },
    {
      "id": "#TSK-103",
      "priority": "High",
      "status": "Pending",
      "title": "Ledger Reconciliation Webhook Handler",
      "project": "FinTech Core API",
      "team": "Core Platform",
      "date": "Dec 04, 2026",
      "description":
          "Ensure idempotent webhook processing for incoming payment gateway settlement callbacks.",
      "notes": "Signature verification middleware merged to staging.",
    },
    {
      "id": "#TSK-104",
      "priority": "High",
      "status": "Completed",
      "title": "Multi-Tenant Role Permission Audit",
      "project": "Admin Console",
      "team": "IAM Team",
      "date": "Nov 28, 2026",
      "description":
          "Audit RBAC policies across organization workspaces to prevent cross-tenant read access.",
      "notes": "Verified and deployed to production.",
    },
  ];

  // ---------- Derived data (no hardcoded counts) ----------

  int _countFor(String filter) => filter == "All"
      ? _tasks.length
      : _tasks.where((t) => t["status"] == filter).length;

  String get _subtitle {
    if (widget.subtitleStats != null) return widget.subtitleStats!;
    final projects = _tasks.map((t) => t["project"]).toSet().length;
    final teams = _tasks.map((t) => t["team"]).toSet().length;
    return "$projects Projects • $teams Teams • ${_tasks.length} Total Tasks";
  }

  Color _priorityColor(String? priority) {
    switch (priority) {
      case "High":
        return const Color(0xFFF87171);
      case "Medium":
        return const Color(0xFFFBBF24);
      default: // Low / unknown
        return const Color(0xFF60A5FA);
    }
  }

  Color _statusColor(String? status) {
    switch (status) {
      case "Completed":
        return const Color(0xFF34D399);
      case "Review":
        return const Color(0xFF60A5FA);
      case "Revision":
        return const Color(0xFFFB923C);
      case "Pending":
      default:
        return const Color(0xFFFBBF24);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = _selectedFilter == "All"
        ? _tasks
        : _tasks.where((t) => t["status"] == _selectedFilter).toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Color(0xFF1A1D24),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          // Top Drag Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // 1. User Header Section
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: const Color(0xFF2563EB),
                  child: Text(
                    widget.initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                // Export / Report Button
                _buildHeaderIconButton(
                  icon: Icons.description_outlined,
                  onTap: widget.onExport ?? () {},
                ),
                const SizedBox(width: 8),
                // Close Button
                _buildHeaderIconButton(
                  icon: Icons.close,
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // 2. Horizontal Filter Chips (counts computed from data)
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final f in _filters)
                  _buildFilterChip(f, "$f (${_countFor(f)})"),
              ],
            ),
          ),

          const SizedBox(height: 12),
          const Divider(color: Colors.white10, height: 1),

          // 3. Task Cards List
          Expanded(
            child: filteredTasks.isEmpty
                ? const Center(
                    child: Text(
                      "No tasks in this category",
                      style: TextStyle(color: Colors.white54, fontSize: 13),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.fromLTRB(
                      16,
                      16,
                      16,
                      16 + MediaQuery.of(context).padding.bottom,
                    ),
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];
                      final isExpanded = _expandedIndex == index;

                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          setState(() {
                            _expandedIndex = isExpanded ? -1 : index;
                          });
                        },
                        child: _buildTaskCard(task, isExpanded),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF262A34),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: Colors.white70, size: 18),
      ),
    );
  }

  Widget _buildFilterChip(String filterKey, String label) {
    final isSelected = _selectedFilter == filterKey;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = filterKey;
          _expandedIndex = 0;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2563EB) : const Color(0xFF252932),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xFF3B82F6) : Colors.white10,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTaskCard(Map<String, String> task, bool isExpanded) {
    final priorityColor = _priorityColor(task["priority"]);
    final statusColor = _statusColor(task["status"]);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF222630),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isExpanded
              ? const Color(0xFF3B82F6).withValues(alpha: 0.6)
              : Colors.white10,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Metadata Row: ID, Priority Tag, Status Pill
          Row(
            children: [
              Text(
                task["id"] ?? "",
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: priorityColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  task["priority"] ?? "",
                  style: TextStyle(
                    color: priorityColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: statusColor.withValues(alpha: 0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      task["status"] ?? "",
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Task Title
          Text(
            task["title"] ?? "",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          // Project Tag, Team Tag, and Due Date.
          // Wrap (instead of Row) so long names flow to the next line
          // rather than causing a RenderFlex overflow on narrow screens.
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _buildSmallTag(
                icon: Icons.folder_outlined,
                iconColor: const Color(0xFF60A5FA),
                text: task["project"] ?? "",
              ),
              _buildSmallTag(
                icon: Icons.groups_outlined,
                iconColor: const Color(0xFFA78BFA),
                text: task["team"] ?? "",
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 12,
                    color: Colors.white54,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    task["date"] ?? "",
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Expanded Section vs Collapsed Prompt
          if (isExpanded) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(color: Colors.white10, height: 1),
            ),
            const Text(
              "DESCRIPTION",
              style: TextStyle(
                color: Colors.white54,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              task["description"] ?? "",
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12.5,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF191C24),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Logs",
                    style: TextStyle(
                      color: Color(0xFF60A5FA),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    task["notes"] ?? "",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12.5,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            const SizedBox(height: 10),
            const Row(
              children: [
                Text(
                  "Tap to view description & notes",
                  style: TextStyle(
                    color: Color(0xFF60A5FA),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 16,
                  color: Color(0xFF60A5FA),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSmallTag({
    required IconData icon,
    required Color iconColor,
    required String text,
  }) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 180),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF2B303C),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: iconColor),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}