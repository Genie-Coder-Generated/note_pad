import 'package:drawer/views/widgets/drawer_header.dart';
import 'package:drawer/views/widgets/drawer_footer.dart';
import 'package:drawer/views/widgets/drawer_options.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Color(0xff6f3333),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const AppDrawerHeader(),
            const AppDrawerOptions(),
            const AppDrawerFooter(),
          ],
        ),
      ),
    );
  }
}
