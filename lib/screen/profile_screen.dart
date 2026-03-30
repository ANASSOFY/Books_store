import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/home_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                const Text(
                  'Profile',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                const CircleAvatar(radius: 30, backgroundColor: Color(0xFFE6E6E6)),
                const SizedBox(height: 8),
                Text(
                  state.fullName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                _ProfileTile(
                  title: 'My Orders',
                  onTap: cubit.openMyOrders,
                ),
                _ProfileTile(
                  title: 'Edit Profile',
                  onTap: cubit.openEditProfile,
                ),
                _ProfileTile(
                  title: 'Reset Password',
                  onTap: cubit.openUpdatePassword,
                ),
                const _ProfileTile(title: 'FAQ'),
                const _ProfileTile(title: 'Contact Us'),
                const _ProfileTile(title: 'Privacy & Terms'),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.title,
    this.onTap,
  });

  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: const Color(0xFFF8F8F8),
      ),
      child: ListTile(
        dense: true,
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
        onTap: onTap,
      ),
    );
  }
}
