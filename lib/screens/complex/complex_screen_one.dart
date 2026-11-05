import 'package:flutter/material.dart';

import '../../widgets/avatar_group.dart';

class ComplexScreenOne extends StatefulWidget {
  const ComplexScreenOne({super.key});

  @override
  State<ComplexScreenOne> createState() => _ComplexScreenOneState();
}

class _ComplexScreenOneState extends State<ComplexScreenOne> {
  static const _days = [
    _Day('SUN', '10'),
    _Day('MON', '11'),
    _Day('TUE', '12'),
    _Day('WED', '13'),
    _Day('THU', '14'),
    _Day('FRI', '15'),
    _Day('SAT', '16'),
  ];

  static const _projects = [
    _ProjectTask(
      category: 'UI/UX Design',
      categoryColor: Color(0xFFF7E5F0),
      categoryTextColor: Color(0xFFB6609A),
      priority: 'High',
      priorityColor: Color(0xFFFFE8E7),
      priorityTextColor: Color(0xFFE36A6A),
      title: 'Create a Landing Page',
      date: 'Mon, 12 July 2022',
      members: ['A', 'M', 'E'],
    ),
    _ProjectTask(
      category: 'Development',
      categoryColor: Color(0xFFFFF0DC),
      categoryTextColor: Color(0xFFCF8A32),
      priority: 'Low',
      priorityColor: Color(0xFFE4F4E8),
      priorityTextColor: Color(0xFF56A76A),
      title: 'Develop a Website',
      date: 'Tue, 13 July 2022',
      members: ['J', 'S', 'L'],
    ),
    _ProjectTask(
      category: 'Research',
      categoryColor: Color(0xFFE7F4EB),
      categoryTextColor: Color(0xFF4F9B66),
      priority: 'Medium',
      priorityColor: Color(0xFFE8ECFF),
      priorityTextColor: Color(0xFF6478D8),
      title: 'Review User Feedback',
      date: 'Wed, 14 July 2022',
      members: ['D', 'K', 'N'],
    ),
  ];

  static const _todayTasks = [
    _TodayTask('Design-2 App Screens', 'Crypto Wallet App', true, ['A', 'M']),
    _TodayTask('Design Homepage', 'Water Company Website', false, ['D', 'S']),
    _TodayTask('Review Landing Page', 'Website Redesign', false, ['J', 'K']),
  ];

  int _selectedDay = 2;
  int _navigationIndex = 0;
  final Set<int> _completedTasks = {0};

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        titleSpacing: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 17,
              backgroundColor: Color(0xFFFFD7C8),
              child: Text(
                'D',
                style: TextStyle(
                  color: Color(0xFF743A2E),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                'Dan Smith',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Поиск',
            onPressed: () {},
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            tooltip: 'Уведомления',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'My Weekly Tasks',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Фильтр задач',
                    onPressed: () {},
                    icon: const Icon(Icons.tune_rounded),
                  ),
                  IconButton(
                    tooltip: 'Добавить задачу',
                    onPressed: () {},
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
              Text(
                '12 Tasks Pending',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF969AA3),
                    ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 66,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _days.length,
                  itemBuilder: (context, index) {
                    final day = _days[index];
                    final selected = index == _selectedDay;
                    return Padding(
                      padding: const EdgeInsets.only(right: 9),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => setState(() => _selectedDay = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: 52,
                          decoration: BoxDecoration(
                            color: selected ? colors.primary : Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                day.name,
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                  color: selected
                                      ? Colors.white70
                                      : const Color(0xFF969AA3),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                day.number,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: selected
                                      ? Colors.white
                                      : const Color(0xFF23252A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Projects',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('See All'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 210,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _projects.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index == _projects.length - 1 ? 0 : 12,
                      ),
                      child: _ProjectCard(project: _projects[index]),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Today's Tasks",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Фильтр задач',
                    onPressed: () {},
                    icon: const Icon(Icons.tune_rounded),
                  ),
                  IconButton(
                    tooltip: 'Добавить задачу',
                    onPressed: () {},
                    icon: const Icon(Icons.add_rounded),
                  ),
                ],
              ),
              Text(
                '4 Tasks Pending',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF969AA3),
                    ),
              ),
              const SizedBox(height: 8),
              ListView.builder(
                itemCount: _todayTasks.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final task = _todayTasks[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _TodayTaskCard(
                      task: task,
                      completed: _completedTasks.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value) {
                            _completedTasks.add(index);
                          } else {
                            _completedTasks.remove(index);
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navigationIndex,
        onDestinationSelected: (index) {
          setState(() => _navigationIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder_rounded),
            label: 'Projects',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon: Icon(Icons.chat_bubble_rounded),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_rounded),
            label: 'Members',
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final _ProjectTask project;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 177,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: _TaskChip(
                  label: project.category,
                  backgroundColor: project.categoryColor,
                  foregroundColor: project.categoryTextColor,
                ),
              ),
              const SizedBox(width: 5),
              _TaskChip(
                label: project.priority,
                backgroundColor: project.priorityColor,
                foregroundColor: project.priorityTextColor,
              ),
            ],
          ),
          const Spacer(),
          Text(
            project.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                ),
          ),
          const SizedBox(height: 10),
          AvatarGroup(members: project.members, extraCount: 3, size: 27),
          const Spacer(),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 12,
                color: Color(0xFF858A94),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  project.date,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: const Color(0xFF858A94),
                        fontSize: 9,
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TodayTaskCard extends StatelessWidget {
  const _TodayTaskCard({
    required this.task,
    required this.completed,
    required this.onChanged,
  });

  final _TodayTask task;
  final bool completed;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 3),
                Text(
                  task.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF9297A0),
                      ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 12,
                      color: Color(0xFF858A94),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        'Mon, 10 July 2023',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: const Color(0xFF858A94),
                            ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          AvatarGroup(members: task.members, extraCount: 1, size: 22),
          const SizedBox(width: 2),
          Checkbox(
            value: completed,
            onChanged: (value) => onChanged(value ?? false),
            visualDensity: VisualDensity.compact,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskChip extends StatelessWidget {
  const _TaskChip({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: foregroundColor,
          fontSize: 8,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Day {
  const _Day(this.name, this.number);

  final String name;
  final String number;
}

class _ProjectTask {
  const _ProjectTask({
    required this.category,
    required this.categoryColor,
    required this.categoryTextColor,
    required this.priority,
    required this.priorityColor,
    required this.priorityTextColor,
    required this.title,
    required this.date,
    required this.members,
  });

  final String category;
  final Color categoryColor;
  final Color categoryTextColor;
  final String priority;
  final Color priorityColor;
  final Color priorityTextColor;
  final String title;
  final String date;
  final List<String> members;
}

class _TodayTask {
  const _TodayTask(this.title, this.subtitle, this.completed, this.members);

  final String title;
  final String subtitle;
  final bool completed;
  final List<String> members;
}
