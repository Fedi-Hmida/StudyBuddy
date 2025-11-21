import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../widgets/role_selection_card.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.background,
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  'Welcome to StudyBuddy',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Choose your role to get started',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 60),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: RoleSelectionCard(
                          title: "I'm a Student",
                          description:
                              'Manage your study schedule and track progress',
                          icon: Icons.person,
                          color: AppColors.studentPrimary,
                          onTap: () {
                            context.push('/auth/sign-up', extra: 'student');
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: RoleSelectionCard(
                          title: "I'm a Parent",
                          description:
                              'Monitor and support your child\'s learning journey',
                          icon: Icons.supervisor_account,
                          color: AppColors.parentPrimary,
                          onTap: () {
                            context.push('/auth/sign-up', extra: 'parent');
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                TextButton(
                  onPressed: () {
                    context.push('/auth/sign-in');
                  },
                  child: const Text(
                    'Already have an account? Sign In',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
