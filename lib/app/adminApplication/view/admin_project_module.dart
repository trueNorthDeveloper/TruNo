import 'package:flutter/material.dart';
import 'package:truenorthflutterfrontend/app/adminApplication/view/admin_all_project_screen.dart';

class AdminProjectModule extends StatefulWidget {
  const AdminProjectModule({super.key});

  @override
  State<AdminProjectModule> createState() => _AdminCreateprojectScreenState();
}

class _AdminCreateprojectScreenState extends State<AdminProjectModule> {
  // final _formKey = GlobalKey<FormState>();
  // final _projectNameController = TextEditingController();
  // final _emailController = TextEditingController();

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(title: const Text("Create Project")),
  //     body: Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: Center(
  //           child: Column(
  //         children: [
  //           SizedBox(
  //             height: MediaQuery.of(context).size.height * 2 / 100,
  //           ),
  //           Container(
  //             decoration: BoxDecoration(
  //                 border: Border.all(width: 2),
  //                 borderRadius: BorderRadius.circular(20)),
  //             width: 500,
  //             child: Padding(
  //               padding: const EdgeInsets.all(50.0),
  //               child: CustomFormLayout(
  //                 formKey: _formKey,
  //                 onSubmit: () {
  //                   print(
  //                       'Name: ${_projectNameController.text}, Email: ${_emailController.text}');
  //                 },
  //                 children: [
  //                   CustomTextFormField(
  //                     labelText: 'Name',
  //                     controller: _projectNameController,
  //                     validator: (value) => value!.isEmpty
  //                         ? 'Please enter your project name'
  //                         : null,
  //                   ),
  //                   SizedBox(height: 16.0),
  //                   CustomTextFormField(
  //                     labelText: 'Email',
  //                     controller: _emailController,
  //                     keyboardType: TextInputType.emailAddress,
  //                     validator: (value) =>
  //                         value!.isEmpty || !value.contains('@')
  //                             ? 'Enter a valid email'
  //                             : null,
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ],
  //       )),
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    final card = <Widget>[
      AdminAllProjectScreen(),
      for (int i = 1; i <= 6; i++) _PlaceholderTileManage('$i'),
    ];
    return LayoutBuilder(builder: (context, constraints) {
      final w = constraints.maxWidth;
      final columns = w >= 1200 ? 2 : (w >= 700 ? 2 : 1);
      return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 420),
          itemCount: card.length,
          itemBuilder: (_, i) => card[i]);
    });
  }
}

class _PlaceholderTileManage extends StatelessWidget {
  const _PlaceholderTileManage(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16)),
        child: Center(
          child: Text(label),
        ),
      );
}
