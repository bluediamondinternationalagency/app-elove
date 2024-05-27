import 'package:flutter/material.dart';

import '../../base.ui.dart';
import 'profile.home.vm.dart';

class ProfileHomeScreen extends StatelessWidget {
  const ProfileHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileHomeViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [

          ],
        ),
      ),
    );
  }
}
