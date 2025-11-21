import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/error_display.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../cubit/subject_cubit.dart';
import '../cubit/subject_state.dart';
import '../widgets/progress_chart.dart';
import '../widgets/subject_card.dart';

class StudentHomePage extends StatefulWidget {
  const StudentHomePage({super.key});

  @override
  State<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  int _selectedIndex = 0;
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    context.read<SubjectCubit>().loadSubjects();
  }

  void _onFilterTap(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
    context.read<SubjectCubit>().filterSubjects(filter);
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedIndex == 1) {
      return _buildProgressPage();
    } else if (_selectedIndex == 2) {
      return _buildProfilePlaceholder();
    }
    
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => context.read<SubjectCubit>().refreshSubjects(),
          child: CustomScrollView(
            slivers: [
              _buildAppBar(),
              _buildHeader(),
              _buildProgressOverview(),
              _buildFilterTabs(),
              _buildSubjectList(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/student-home/add-subject'),
        backgroundColor: AppColors.studentPrimary,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppColors.studentPrimary,
      title: const Text(
        'My Study Plan',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.account_circle),
          onPressed: () => context.push('/student-home/profile'),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.studentPrimary, AppColors.studentPrimary.withOpacity(0.7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hello, Student!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('EEEE, MMMM d, y').format(DateTime.now()),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 35, color: AppColors.studentPrimary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressOverview() {
    return SliverToBoxAdapter(
      child: BlocBuilder<SubjectCubit, SubjectState>(
        builder: (context, state) {
          if (state is SubjectsLoaded) {
            return Card(
              margin: const EdgeInsets.all(16),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              '${state.subjects.length}',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text('Total Subjects'),
                          ],
                        ),
                        SizedBox(
                          width: 100,
                          height: 100,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CircularProgressIndicator(
                                value: state.completionRate / 100,
                                backgroundColor: Colors.grey[300],
                                strokeWidth: 8,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.doneGreen,
                                ),
                              ),
                              Center(
                                child: Text(
                                  '${state.completionRate.toInt()}%',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatBadge(
                          '${state.todoCount} To Do',
                          AppColors.todoRed,
                        ),
                        _buildStatBadge(
                          '${state.doingCount} Doing',
                          AppColors.doingYellow,
                        ),
                        _buildStatBadge(
                          '${state.doneCount} Done',
                          AppColors.doneGreen,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildStatBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return SliverToBoxAdapter(
      child: Container(
        height: 50,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            _buildFilterTab('All', 'all'),
            _buildFilterTab('To Do', 'todo'),
            _buildFilterTab('Doing', 'doing'),
            _buildFilterTab('Done', 'done'),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTab(String label, String value) {
    final isSelected = _selectedFilter == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => _onFilterTap(value),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.studentPrimary : Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: isSelected ? AppColors.studentPrimary : Colors.grey[300]!,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubjectList() {
    return BlocConsumer<SubjectCubit, SubjectState>(
      listener: (context, state) {
        if (state is SubjectError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state is SubjectOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is SubjectLoading) {
          return const SliverFillRemaining(
            child: LoadingIndicator(),
          );
        } else if (state is SubjectError) {
          return SliverFillRemaining(
            child: ErrorDisplay(
              message: state.message,
              onRetry: () => context.read<SubjectCubit>().loadSubjects(),
            ),
          );
        } else if (state is SubjectsLoaded) {
          final subjects = state.filteredSubjects;
          
          if (subjects.isEmpty) {
            return SliverFillRemaining(
              child: EmptyState(
                message: _selectedFilter == 'all'
                    ? 'No subjects yet. Tap + to add your first subject!'
                    : 'No ${_selectedFilter == 'todo' ? 'To Do' : _selectedFilter == 'doing' ? 'Doing' : 'Done'} subjects',
                icon: Icons.book_outlined,
                actionLabel: _selectedFilter == 'all' ? 'Add Subject' : null,
                onAction: _selectedFilter == 'all'
                    ? () => context.push('/student-home/add-subject')
                    : null,
              ),
            );
          }

          return SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return SubjectCard(
                  subject: subjects[index],
                  onTap: () => context.push(
                    '/student-home/subject/${subjects[index].id}',
                  ),
                );
              },
              childCount: subjects.length,
            ),
          );
        }

        return const SliverFillRemaining(
          child: Center(child: Text('Something went wrong')),
        );
      },
    );
  }

  Widget _buildProgressPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Progress'),
        backgroundColor: AppColors.studentPrimary,
      ),
      body: BlocBuilder<SubjectCubit, SubjectState>(
        builder: (context, state) {
          if (state is SubjectsLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            'Subject Status Distribution',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 200,
                            child: ProgressChart(
                              todoCount: state.todoCount,
                              doingCount: state.doingCount,
                              doneCount: state.doneCount,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildStatCard(
                    'Total Subjects',
                    '${state.subjects.length}',
                    Icons.book,
                  ),
                  _buildStatCard(
                    'Completion Rate',
                    '${state.completionRate.toInt()}%',
                    Icons.check_circle,
                  ),
                ],
              ),
            );
          }
          return const LoadingIndicator();
        },
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppColors.studentPrimary, size: 32),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePlaceholder() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.studentPrimary,
      ),
      body: const Center(
        child: Text('Profile page - To be implemented'),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      selectedItemColor: AppColors.studentPrimary,
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart),
          label: 'Progress',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
