import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundImage: AssetImage('assets/images/avatar.jpg'),
          radius: 45,
        ),
        SizedBox(height: 10),
        Text(
          '用户昵称',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 5),
        Text(
          '用户简介或其他信息',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}