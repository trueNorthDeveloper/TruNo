import 'package:flutter/widgets.dart';

class AdminAllProjectScreen extends StatefulWidget {
  const AdminAllProjectScreen({super.key});
  @override
  State<AdminAllProjectScreen> createState() => _AdminAllProjectScreenUiState();
}

class _AdminAllProjectScreenUiState extends State<AdminAllProjectScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Center(
          child: Text("project record"),
        );
      },
    );
  }
}
